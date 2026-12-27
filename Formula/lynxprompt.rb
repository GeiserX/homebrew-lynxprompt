# typed: false
# frozen_string_literal: true

class Lynxprompt < Formula
  desc "Keep, version and share the files that steer coding agents"
  homepage "https://lynxprompt.com"
  url "https://registry.npmjs.org/lynxprompt/-/lynxprompt-5.0.0.tgz"
  sha256 "806cc4685bb876b4615b05a90474a402cd76d1b96641b8ee5dcb0c7c0f9d10fa"
  license "AGPL-3.0-or-later"

  depends_on "node@22"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/lynxprompt --version").strip
  end
end
