package main

import (
	"context"
	"testing"

	"github.com/bjw-s-labs/container-images/testhelpers"
)

func Test(t *testing.T) {
	ctx := context.Background()
	image := testhelpers.GetTestImage("ghcr.io/bjw-s-labs/crowdsec-firewall-bouncer:rolling")

	t.Run("Check bouncer version", func(t *testing.T) {
		testhelpers.TestCommandSucceeds(t, ctx, image, nil, "/usr/local/bin/crowdsec-firewall-bouncer", "-version")
	})

	// iptables and ipset need the host kernel to run, so check the files only.
	t.Run("Check iptables uses the nf_tables backend", func(t *testing.T) {
		testhelpers.TestCommandSucceeds(t, ctx, image, nil, "/bin/sh", "-c", "readlink -f /usr/sbin/iptables | grep -q xtables-nft-multi")
	})

	t.Run("Check ipset exists", func(t *testing.T) {
		testhelpers.TestFileExists(t, ctx, image, "/usr/sbin/ipset", nil)
	})
}
