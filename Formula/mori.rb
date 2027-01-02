class Mori < Formula
  desc "Terminal coding agent with isolated profiles and multiple model providers"
  homepage "https://github.com/Lorpaves/mori"
  version "2.1.346+mori.5"
  license "MIT"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.5/mori-darwin-arm64", using: :nounzip
      sha256 "fa6f236960279406d6e10c393c8d7ceaa0c822d9a0de79e568217eb1e9bb344d"
    end

    on_intel do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.5/mori-darwin-x64", using: :nounzip
      sha256 "c40d3cea67e04c2021878152a9ae706af0ebb04e17dfb02871b1e3b9488dde56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.5/mori-linux-arm64", using: :nounzip
      sha256 "97cca511173fdf1975a2ab5f40f1159b6d2f883dfb7e66bc3c39281a20ecccfb"
    end

    on_intel do
      url "https://github.com/Lorpaves/mori/releases/download/v2.1.346%2Bmori.5/mori-linux-x64", using: :nounzip
      sha256 "e1c11bf8946bcbfd10246d5954537331d359d7af70d19b57fb56673bec5bf453"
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
