Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541877;
	b=AOvkYr3gxDykXaX4fgKGhodAHkVf3j2Xf2ZW0dn3b1AI5iFhr6uuvxPJSWeMag12kFiE
	 UHTxjqnlPwXYGYp1EqaFNizQPf2g+ZavEQH1hBE4/aNvbz3UnUvcnYTFyACQld6zXF/Od
	 NggAIzEj0v5lvF58kO6uhIB4jKtjLPzDKOhbw+JROOZlx3Y9LIsFbrx1CL2762prvmXA7
	 Smk+kDk1+EM1bSpDLIwRIqVDRRwTN83YnO1GjjvPYjFf4vDEUXMCBAevk+gqRLyfzfbwv
	 tJtyJgvPh37VK7WpSL8mhjWf7INouJDin7P7EgW+VNx2fZBXwSyEKcMvWKwiXFJLP1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2fWDD6Ic7dqNZkRGArm0TE4+WfpTw2YD4SQRTwwoOC8=;
	b=SR4ugdMsl/nzVx/C6QWukgFQJAw2pEmuHMmtu/xmEPhUzxp7YCBHJlEd/eWasOyzwsjq
	 V4MQ4zrvMprf1u7HgA1jML8qNJDbfSVRcgYzv7IWTP3hEnkeZp53u+xFoRXxNI+1s4h+K
	 ATmEyZMUS0ONUxuIKVcedaqVUNJ/MPg/SPKhJaz6UpcUEt9y4KM7C5wEPfbW3Xj23f23c
	 iYQEvrxXB5PYF5mSBP1GZ5Ua4B/gTlqo+5vNppKhdv6gQQw+a1RvROQa8iROyst766KM/
	 6Eu3RtjDBXnmZkpgg9C4eoaOpL+Hc7s/4/7g3pfENrzc2kWp/JYC6sbFwFYQB4L3kmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8FKGU+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E76606A330
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 10:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8FKGU+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96EFC1F000DC;
	Tue, 29 Dec 2026 10:57:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798541877;
	bh=2fWDD6Ic7dqNZkRGArm0TE4+WfpTw2YD4SQRTwwoOC8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I8FKGU+KjZoYAmglb4JwflK+Kjx0r/yyzEF3/cvPoVwkk7lprK5K0BYN2BgC3t8j6
	 AdruB++fN6MHCbJN45agZqMzJL1IsJE0pgMrxWRjdi30TabFlkHQrdGbo/2m7MaMzm
	 pcV8ctQvqJTZWLy4pYyze3d7axYg0VdrY0ebMotEotQBGH/PvsAU0Rg/bxT14uLHU1
	 FNRyVU27QGPYt2aH7x+NQHgdSezSosmhkY1KagzBNTQEZmKFk5bClhf4cIJxpnlrvO
	 MuuwZxEeJyBlO8UUkpIMpCVgomVDgYNjDJSNSZb8L+y3nnv0aRmVx9wCCcKC9er2Li
	 /K7Vej5kixCIA==
Message-ID: <sashiko-outbox-291393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] selftests: mptcp: turn forwarding off in the
 test namespaces
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eva Kurchatova" <eva.kurchatova@virtuozzo.com>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261228105605.3800235-1-eva.kurchatova@virtuozzo.com>
References: <20261228105605.3800235-1-eva.kurchatova@virtuozzo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:57:57 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] selftests: mptcp: missing Signed-off-by trailer in commit
  message
- [Low] selftests: mptcp: missing Fixes trailer in bug-fix commit
  message
- [Low] selftests: mptcp: mptcp_lib_ns_init() leaves default IPv4
  forwarding set
--

commit 3d6bc6b252a1d9237c33b272b5d5f505adee549c
Author: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

> selftests: mptcp: turn forwarding off in the test namespaces
>
> A new namespace inherits net.ipv4.ip_forward from the host. On a host
> that routes, "invalid address, ADD_ADDR timeout" in mptcp_join.sh then
> counts 0 JOINs where it wants 1. The SYN to the unreachable address the
> server announces draws an ICMP error instead of being dropped, so each
> ADD_ADDR retransmission starts a subflow attempt that fails at once,
> the unreachable address uses up both accepted slots, and the valid
> address announced after it never gets a subflow.
>
> Turn IPv4 and IPv6 forwarding off when the namespaces are set up. IPv6
> forwarding is inherited only with net.core.devconf_inherit_init_net
> set to 1 or 3, but clearing it costs nothing. mptcp_connect.sh and
> simult_flows.sh, which need a router, turn both on again where they
> need them.

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required by
Documentation/process/submitting-patches.rst before merging.

[Severity: Low]
This fixes a selftest failure on hosts with IPv4 forwarding enabled.
Should it include:

  Fixes: 8da6229b9524 ("selftests: mptcp: timeout testcases for multi addre=
sses")

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_lib.sh b/tools/testi=
ng/selftests/net/mptcp/mptcp_lib.sh
> index e1c8c6fd88207..b80ebe95bf797 100644
> --- a/tools/testing/selftests/net/mptcp/mptcp_lib.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_lib.sh
> @@ -558,6 +558,9 @@ mptcp_lib_ns_init() {
>  	local netns
>  	for netns in "${@}"; do
>  		ip netns exec "${!netns}" sysctl -q net.mptcp.enabled=3D1
> +		# A new netns inherits ip_forward from the host
> +		ip netns exec "${!netns}" sysctl -q net.ipv4.ip_forward=3D0
> +		ip netns exec "${!netns}" sysctl -q net.ipv6.conf.all.forwarding=3D0

[Severity: Low]
Can this leave net.ipv4.conf.default.forwarding enabled on newly created
test interfaces?

A new network namespace inherits both ipv4.devconf_all and
ipv4.devconf_dflt in devinet_init_net().  When the host has
net.ipv4.ip_forward=3D0 and net.ipv4.conf.default.forwarding=3D1,
devinet_sysctl_forward() skips inet_forward_change() on a 0 -> 0 write.

veth interfaces created afterward inherit devconf_dflt in inetdev_init(),
so ip_error() still sees IN_DEV_FORWARD(in_dev) set and generates ICMP
errors, reproducing the ADD_ADDR timeout failure in mptcp_join.sh.
Setting net.ipv4.conf.default.forwarding=3D0 as well would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228105605.3800=
235-1-eva.kurchatova@virtuozzo.com?part=3D1
