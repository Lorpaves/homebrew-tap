class Mori < Formula
  desc "Terminal coding agent with isolated profiles and multiple model providers"
  homepage "https://github.com/Lorpaves/mori"
  version "2.1.346+mori.6"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.6/mori-darwin-arm64", using: :nounzip
      sha256 "a8973f2cd3a25a3140c5268eea5064959f17c11d70619207df02bcd464f8dbf4"
    end

    on_intel do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.6/mori-darwin-x64", using: :nounzip
      sha256 "06b2906d5b3a63dd67273d4b8563aca6976148dbd86a7ac38705bc3dd83f5180"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.6/mori-linux-arm64", using: :nounzip
      sha256 "4facb031f5c19b0b3a1320f8e0f1563dd2cdaedc945c7e1151ed964d11a25c51"
    end

    on_intel do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.6/mori-linux-x64", using: :nounzip
      sha256 "25fa8b72098b62f0eb194f1b708c5771aed73b71328d06e25e82b680d8fb5b56"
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
