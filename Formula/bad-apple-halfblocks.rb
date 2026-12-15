class BadAppleHalfblocks < Formula
  desc "8000x6000 Subpixel 8-Core Unicode Half-Block Bad Apple!! Studio"
  homepage "https://github.com"
  url "https://github.com/Kilian-star/bad-apple-halfblocks/archive/refs/tags/v1.0.5.tar.gz"
  sha256 "69eb8ade30e2d6d1d13ad9f2399e6b5da9765c42f9e2c7f425a147ba2db3f8b3"
  license "MIT"

  depends_on "uv"

  def install
    libexec.install "bad_apple_halfblocks.py"
    (bin/"bad-apple-halfblocks").write <<~EOS
      #!/usr/bin/env bash
      exec "#{Formula["uv"].opt_bin}/uv" run "#{libexec}/bad_apple_halfblocks.py" "$@"
    EOS
  end
end
