class Attic < Formula
  desc "Offline disk explorer for macOS: where the space went and what to clean"
  homepage "https://github.com/sergiommarcial/attic"
  url "https://github.com/sergiommarcial/attic/archive/refs/tags/v0.5.2.tar.gz"
  sha256 "17722941f37696307535daa18bbcd5d06b1918399a90c79d6127b49d27571365"
  license "MIT"

  bottle do
    root_url "https://github.com/sergiommarcial/attic/releases/download/v0.5.2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "07991369145127d85aef840330365ff7e7c1946ca16482372bae3b3caf80aa90"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "fa9a4f4d51a9cd6eb7411aa8788ab06aa773dc3a6f39791899dd7612278bc36c"
  end

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/attic")
  end

  service do
    run [opt_bin/"attic", "daemon"]
    keep_alive successful_exit: false
    throttle_interval 300
    process_type :background
    nice 10
    log_path var/"log/attic.log"
    error_log_path var/"log/attic.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/attic --version")
    assert_match "No scan yet", shell_output("#{bin}/attic status")
  end
end
