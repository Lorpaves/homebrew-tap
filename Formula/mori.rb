class Mori < Formula
  desc "Terminal coding agent with isolated profiles and multiple model providers"
  homepage "https://github.com/Lorpaves/mori"
  version "2.1.346+mori.8"
  license "MIT"
  url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.8/mori-darwin-arm64", using: :nounzip
  sha256 "c64668353f76210cf576ad460c538178cd4e4f6e715308e3a7347012dd490ec0"

  depends_on arch: :arm64
  depends_on macos: :ventura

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
