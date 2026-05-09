class GeminiCliTelegram < Formula
  desc "Connect Gemini CLI to Telegram"
  homepage "https://github.com/ibidathoillah/gemini-cli-telegram"
  url "https://registry.npmjs.org/gemini-cli-telegram/-/gemini-cli-telegram-0.2.0.tgz"
  sha256 "d70db85a7a7f6bdedc2ee1bd2f5bb5e616b754ab9fa5392e8a4cf65f276094e1"
  license "Apache-2.0"

  depends_on "node@20"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    system "#{bin}/gemini-cli-telegram", "--version"
  end
end
