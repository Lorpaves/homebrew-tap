class Mori < Formula
  desc "Terminal coding agent with isolated profiles and multiple model providers"
  homepage "https://github.com/Lorpaves/mori"
  version "2.1.346+mori.3"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.3/mori-darwin-arm64", using: :nounzip
      sha256 "745891f8240212e4add0c55e25f686f99caba5be1fbcad6337d85c77c76fa17a"
    end

    on_intel do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.3/mori-darwin-x64", using: :nounzip
      sha256 "d5b186403c5be70b0c32ff8d2a652012507dc4c964c51f137ab6f6647357311e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.3/mori-linux-arm64", using: :nounzip
      sha256 "929ea07029dd386de2349397b6a03f4c2e2d0fecdbe9c5ae09d7bcd5da713470"
    end

    on_intel do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.3/mori-linux-x64", using: :nounzip
      sha256 "173eb6582224b609620f8f4a0eede8d500fddc0d737f5a1ebbc4e7f02fabdf73"
    end
  end

  def install
    bin.install File.basename(stable.url) => "mori"
    chmod 0755, bin/"mori"
  end

  test do
    assert_equal "#{version} (Mori)", shell_output("#{bin}/mori --version").strip

    ENV["MORI_CONFIG_DIR"] = testpath/"profile"
    ENV["MORI_PROVIDER"] = "openai"
    ENV["MORI_BASE_URL"] = "https://example.invalid/v1"
    ENV["MORI_MODEL"] = "test-model"
    ENV["MORI_API_KEY"] = "test-only"
    assert_match "test-model", shell_output("#{bin}/mori auth status --text")
  end
end
