class Mori < Formula
  desc "Terminal coding agent with isolated profiles and multiple model providers"
  homepage "https://github.com/Lorpaves/mori"
  version "2.1.346+mori.4"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.4/mori-darwin-arm64", using: :nounzip
      sha256 "cb2368beb92847a508f9518ade2909222bb83d65582b34f84abb1ec435a0db7c"
    end

    on_intel do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.4/mori-darwin-x64", using: :nounzip
      sha256 "c10311131ed9dbc84076e9cb321ebac5f44681727c94e87a793e277e5d1f57db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.4/mori-linux-arm64", using: :nounzip
      sha256 "0ec6ac5c051b53045f1e86afeba07e9dc0a18adad82739e57ea60d65e0452f6f"
    end

    on_intel do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.4/mori-linux-x64", using: :nounzip
      sha256 "bd7d68422f15c49fb80cbfd56c14ab011c34b1f3f0944a31916f4c4a6cdd1728"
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
