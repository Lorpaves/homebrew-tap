class Mori < Formula
  desc "Terminal coding agent with isolated profiles and multiple model providers"
  homepage "https://github.com/Lorpaves/mori"
  version "2.1.346+mori.2"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.2/mori-darwin-arm64", using: :nounzip
      sha256 "e3ac279612091a2188e0c737f7df6e1742123637a2abb19a795cfdcef122fb61"
    end

    on_intel do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.2/mori-darwin-x64", using: :nounzip
      sha256 "05d20de39b8a4f3cd2e225a60e3e036d7f4a69cf10ef31a5844d812978d7e08f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.2/mori-linux-arm64", using: :nounzip
      sha256 "67a75ce5e6971e6d14e8a90f9af9492115ca4a425b8f73cf2f4b3bd76213ece2"
    end

    on_intel do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.2/mori-linux-x64", using: :nounzip
      sha256 "061ecc855fa3a7a955534d9b6699a62f6466cd06bead9e2d5545de4ba124d3b2"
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
