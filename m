Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360528;
	b=Vw9vfPuRkAKzgsHDeE1nlrBdObYYw6QigGjZ1EBc6FrqoeTUVHzhSJTzvckB3NSq/yl3
	 J/F31RUHwu4co7waogslVquSojhQHERXTiLrr26AUQyf3uGhBbd+iqQCkttOkwTreB1Na
	 X6YCcUcxps56X35X96QWjQ8Hg9b6F9t3beL4AsQj3jL2Jc64RmZ2b4mzIWpWRYOIZE6sr
	 TVcEcpH7BPw0cPiPbu8crcz/JU/TyfoMLChUIxduzOP1xlTwV5lHeOJEipo4/sAX46HIg
	 R82wF8/TI4BJuc1HYyTSzCjF4trsqgH7Y/g4JT+ww2jk0fDbanIMwoZk/PJ6bNFLV/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rznlMmeieFV4LtgWP816SnS66yRt7DFO1HglXxXV4Sw=;
	b=RZdtBoPq8d910DYOZ70qZPKjncWlj2lN4bNLc/wRrMCXDZT+SYYmzm6e9E3JaKTZ29ms
	 9F4Hu8/k5M5+Ee2qWlPm1MQvYj5zgVamCeVJSQxSIBRBWcw3SEylXLA8iCyScaNuNhCgr
	 Dr1UQPHVViw0YO9SRIvj08ZoeCBJVlUarQ+21oQGz937pq/xcnJ44gcjQ34dxm38zY+z7
	 zOkRZrEkKLWCeZAiEd0uZQY6aGmom1AUpbhiTXqh2KWb0XNguuESqoQKXqVckciwnbKm+
	 bPI/GXAWEG3pmO9Ur+z2sCnkcvG6ABr/09uHIBp4m2d5q5X6HCmTV18JiIYiUHVZV7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5rgBrCn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04ED8606A31D
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 18:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5rgBrCn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 852091F01566;
	Tue, 15 Dec 2026 18:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360527;
	bh=rznlMmeieFV4LtgWP816SnS66yRt7DFO1HglXxXV4Sw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W5rgBrCnQa5VsU1SRC+teTCVY7LwFf5np28e42UT0+gtbzc8vQ4wlUA0JJAE7GNGs
	 AIiBczkfdZZ4wGDNb/YyaR4AQoqQ6Bsyz+CXdj6jayMIuOwQM2gEF1RnjgypU2W/fz
	 MDyLrMPczcKmp+eI2HVp7uOeqpnJw4cdN9BA9W/JDhGW9dxryF4DPXqorA8ObkdVxv
	 zeekn1Lqes5fCv87FQGtmSZPRbdPmq1H5e6Te5M6AJiW3tepjPTNRx4tYyyhvOjHZI
	 TvaWXKKPKQbg7SMuC22Ml4pUqG1cDKtRbpR1KUppukeJojPKhSR6Ip92WsNp33f3jw
	 h1XQ/Ok0k8Fog==
Message-ID: <sashiko-outbox-271268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 09/13] selftests: mptcp: join: check re-adding
 signal+subflow ID 0 endp
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-9-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
 <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-9-93da7d8d2e37@kernel.org>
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
Date: Tue, 15 Dec 2026 18:48:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: mptcp: mark_as_skipped() exits without killing
  tests_pid
--

commit a3325361ba37a283d22b51d0119b4a5021841b54
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

selftests: mptcp: join: check re-adding signal+subflow ID 0 endp

This commit extends the "delete and re-add" subtest in mptcp_join.sh to re-=
add
the ID 0 endpoint with both the signal and subflow flags on the second and
third rounds, while dropping the resulting ADD_ADDR packets via nftables.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/test=
ing/selftests/net/mptcp/mptcp_join.sh
> index c3ccce96b45b1..4c045532f1370 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> @@ -4387,17 +4387,26 @@ endpoint_tests()
>  		ip netns exec "${ns2}" nft insert rule ip filter OUTPUT \
>  			ip saddr 10.0.1.2 meta l4proto tcp \
>  			"${RM_ADDR_OFFSETS}" drop || nft=3D0
> -		local i
> +		# No ADD_ADDR to ns1: it could try to connect back to ns2's port
> +		local i flags=3D"subflow" signal=3D"signal,subflow"
> +		ip netns exec "${ns2}" sysctl -q net.mptcp.add_addr_timeout=3D0
> +		if ! ip netns exec "${ns2}" nft insert rule ip filter OUTPUT \
> +				meta l4proto tcp \
> +				tcp option mptcp subtype add-addr drop; then
> +			mark_as_skipped "unable to set the 'add addr' rule"
> +			signal=3D"subflow"
> +		fi

[Severity: Low]
Can mark_as_skipped() exit here while the background tests_pid job is still
running?

When nft fails to insert the rule and SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATUR=
ES
is enabled, mark_as_skipped() -> mptcp_lib_fail_if_expected_feature() exits
the main shell immediately, bypassing mptcp_lib_kill_group_wait $tests_pid.

The exit trap (cleanup_partial() -> mptcp_lib_ns_exit()) only kills process=
es
inside ns1 and ns2, leaving the tests_pid subshell alive in the root netns.
Once mptcp_connect is killed, do_transfer() unblocks, recreates
/tmp/${ns}.out via mptcp_lib_nstat_get(), and prints spurious failure outpu=
t.

Checking nft support before starting run_tests, or killing tests_pid before
calling mark_as_skipped(), would avoid the teardown race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-net-next-m=
ptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org?part=3D9
