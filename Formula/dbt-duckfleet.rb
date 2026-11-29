class DbtDuckfleet < Formula
  desc "dbt-core v2 with DuckFleet as a built-in adapter"
  homepage "https://github.com/athvin/dbt"
  version "0.1.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.15/dbt-darwin-aarch64.tar.gz"
      sha256 "ae1607621c36b41e52bb73a5f91fb888e16f08c073004a9420cd14ca26cdca47"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.15/dbt-darwin-x86_64.tar.gz"
      sha256 "f6b52fce6cab5c7ef55334d127006715086ce59f87b1dbef738cc8a5486e3267"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.15/dbt-linux-aarch64.tar.gz"
      sha256 "0ece3aa211630c534d2c99c6c7f61998a1b9270fb5de5a527eb207079cbf29c0"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.15/dbt-linux-x86_64.tar.gz"
      sha256 "9768707e22d80fdb6d688244c3b1f6b974be8c47ec7e920821b44446535fe838"
    end
  end

  # Installs a `dbt` command: unlink any other dbt (pip, pipx) on PATH first.
  def install
    bin.install "dbt"
  end

  test do
    assert_match "dbt", shell_output("#{bin}/dbt --version")
  end
end
