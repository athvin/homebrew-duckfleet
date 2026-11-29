class DbtDuckfleet < Formula
  desc "dbt-core v2 with DuckFleet as a built-in adapter"
  homepage "https://github.com/athvin/dbt"
  version "0.1.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.11/dbt-darwin-aarch64.tar.gz"
      sha256 "8927d234bcb4060db6fdcc220561a9aed57e0b74dabbf5d1292f8a510db2d511"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.11/dbt-darwin-x86_64.tar.gz"
      sha256 "5cb27c6141c636716b1f1fd685554bf10bec08f4a9460793e18915e9c989abeb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.11/dbt-linux-aarch64.tar.gz"
      sha256 "331921bdcda929e011a8e98e1d1cfc17ef214893f6de7e242de2376951592bee"
    end
    on_intel do
      url "https://github.com/athvin/dbt/releases/download/duckfleet-v0.1.11/dbt-linux-x86_64.tar.gz"
      sha256 "5d30379d64d9af39f3243e3781678c6ca89cfbad6a4f1be3abe11716e5fa9af0"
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
