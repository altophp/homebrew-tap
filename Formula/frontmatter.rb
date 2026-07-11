class Frontmatter < Formula
  desc "Extract front matter from files"
  homepage "https://github.com/altophp/frontmatter-cli"
  url "https://github.com/altophp/frontmatter-cli/releases/download/v0.1.0/frontmatter.phar"
  sha256 "REPLACE_ON_FIRST_RELEASE"
  license "MIT"
  version "0.1.0"

  depends_on "php"

  def install
    bin.install "frontmatter.phar" => "frontmatter"
  end

  test do
    system "#{bin}/frontmatter", "--help"
    assert_match "frontmatter", shell_output("#{bin}/frontmatter --version")
  end
end
