Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022610;
	b=hnju5Yhj+1cHzKXW169VWUIVFrnRC3I/xIwzhmLVMrkZIHO6WaeDUrDbhVwhuz3Jr2Kj
	 fPkMAJt6iEBsNzW1mdgdSqKqjfvhOIk4ReWxMhQ8iBjHvKSUPk43ZgOCAoXanpU4hZ/XR
	 a2HezmcXtqVYGQwQ0D+IiVRdFpvNG9ggFsJLMk4DtY81Jw+tSdoCKGPmXsnjWqHR+HMS6
	 lq1AhtthholgT7hq28s8rhwbYpXZNWt79Iolr3qeuVOP9ie2DmvZFG2NAmDTKz7crNTSC
	 mqWqbUCcLBLF/yaUNpSzwRoxwJXAA+8jAdxp1rVYxsRm5+hjccvj7BN+D3DWDA4Aqww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022610;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IzbjAhavXKYHTY+d4MUjbq7EsPDei9Sbxbg1puvUvjY=;
	b=bGeW5uU4rk0JR2rxIypANOEVt9/FbBFBUpnpR+5CcdecgAtBRB1ZMGr/Pw5I51rwUBTz
	 TVjgOBqPOHZsU7fybFE+GdhInzesWveC/+8xHD/alMSigO6Rs00BxcAVUb83u+IZ39/qG
	 0oaVzeK+oXK+3tUSkY2flumUICxdisfmBXUJlHBW7yqn4az02OqafohwJdHArer65up8o
	 J0Kde/H76EAbFV9nDNyyA8pE+0fZDqzT3QXhIT4r0xWm8K/K2mT1b2CXyB0NgBBMplVdb
	 uLwxHC7DMCNkuG+LTP5IWyanSFpeXX1wUD+aPcFbVf9/3p6HeXPGoPW80GG8Vj82mFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1NmftN0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A091E606A325
	for <mptcp@lists.linux.dev>; Fri, 11 Dec 2026 20:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1NmftN0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16D2E1F0156A;
	Fri, 11 Dec 2026 20:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022610;
	bh=IzbjAhavXKYHTY+d4MUjbq7EsPDei9Sbxbg1puvUvjY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=g1NmftN0TJDb6LmjCVyJYZ5bcZChlCm9FlF17RHGzLr+K7mXu6R+eEIOzTmiIs4G4
	 GwBzr+4OzjYTtZxOjTxWFAjIBfxxCBHIlplKyJe0AH2FcD9fTeBmLc7Ni2SGAfURcq
	 dSPvrp2baE6fHLEH72gU2fDicb5ma+aMsG+hROEpmDZfukIJu8D/7e20yCvKD73z04
	 sV0rxrmSsRz+ybIuzWz1f1Z7oiFuAix46BEoe7ELX1rEWllMVF26k3UT6JO0i5xMA7
	 ZHrJh7Rq+3D0WM8Fm+ZK1PUHNOt/ezSuJ/rs8tffXozqrIpb3n99KnYntbGAsYd14z
	 augR0y1YRH+dg==
Subject: Re: [PATCH mptcp-next v16 06/12] selftests: net: msg_zerocopy: add
 MPTCP support
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 11 Dec 2026 20:56:49 +0000
Message-ID: <179702260960.3145.16022258637498561631@kernel.org>
In-Reply-To: <fe5bf0f58ccdb59ec5fa3b87ea4393b67cf9d73b.1796884991.git.tanggeliang@kylinos.cn>
References: <fe5bf0f58ccdb59ec5fa3b87ea4393b67cf9d73b.1796884991.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new 'sg off' round at the end of
  tools/testing/selftests/net/msg_zerocopy.sh does not test the non-SG…
- [Low] In the default (no-argument) suite of
  tools/testing/selftests/net/msg_zerocopy.sh, the new MPTCP sub-runs…

--

selftests: net: msg_zerocopy: add MPTCP support

This adds an "mptcp" mode to the msg_zerocopy selftest, plus a "check"
mode that probes MPTCP socket creation and SO_ZEROCOPY support. The
script runs the IPv4 and IPv6 MPTCP tests in the default suite. For tcp
and mptcp it also adds an extra zerocopy round with SG turned off on the
veth pair.

> diff --git a/tools/testing/selftests/net/msg_zerocopy.sh b/tools/testing/selftests/net/msg_zerocopy.sh
> index 28178a38a4e7b..7ad9ae177b7b8 100755
> --- a/tools/testing/selftests/net/msg_zerocopy.sh
> +++ b/tools/testing/selftests/net/msg_zerocopy.sh
> @@ -32,13 +32,21 @@ if [[ "$#" -eq "0" ]]; then
>  	$0 4 udp -t 1 || ret=1
>  	$0 6 udp -t 1 || ret=1
>  
> +	rc=0
> +	$0 4 mptcp -t 1 || rc=$?
> +	[[ "${rc}" == "0" || "${rc}" == "4" ]] || ret=1
> +
> +	rc=0
> +	$0 6 mptcp -t 1 || rc=$?
> +	[[ "${rc}" == "0" || "${rc}" == "4" ]] || ret=1
> +
>  	[[ "$ret" == "0" ]] && echo "OK. All tests passed"
>  	exit $ret

[Severity: Low]
If either MPTCP sub-run exits with 4, ret stays 0. The default suite
then prints "OK. All tests passed" and exits 0.

Take a kernel without CONFIG_MPTCP, or one without MPTCP SO_ZEROCOPY
support. Wouldn't the net selftest run report the same PASS there as on
a kernel where the MPTCP zerocopy tests actually ran? The only sign of
the skip is the "SKIP: MPTCP ..." line printed by the sub-run.

The commit message says:

    The default suite treats exit 4 as a skip and any other failure as
    an error.

In practice the skip is counted as a pass. Could the final summary line
say that some subtests were skipped?

A later patch in the series, "selftests: mptcp: cover msg_zerocopy
test", adds a separate wrapper under net/mptcp/ that reports skips for
each subtest through TAP. The net/ default suite is still the same at
the end of the series.

[ ... ]

> @@ -143,8 +175,8 @@ do_test() {
>  		-S "${SADDR}" -D "${DADDR}" ${ARGS} "${TXMODE}" -Z 0 || ret=1
>  	wait
>  
> -	# next test is unconnected tx to dummy0, cannot exercise with tcp
> -	[[ "${TXMODE}" == "tcp" ]] && return
> +	# next test is unconnected tx to dummy0, cannot exercise with tcp/mptcp
> +	[[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]] && return

[ ... ]

> @@ -158,4 +190,14 @@ do_test() {
>  do_test "${EXTRA_ARGS}"
>  do_test "-z ${EXTRA_ARGS}"
>  
> +if [[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]]; then
> +	if ip netns exec "${NS1}" ethtool -K "${DEV}" sg off 2>/dev/null &&
> +	   ip netns exec "${NS2}" ethtool -K "${DEV}" sg off 2>/dev/null; then
> +		echo -e "\nipv${IP} ${TXMODE} sg off\n"
> +		do_test "-z ${EXTRA_ARGS}"

[Severity: Medium]
Does this round reach the path that the commit message describes as "to
cover the non-SG fallback path"?

ethtool -K sg off only clears NETIF_F_SG in dev->features. For TCP
sockets, and so for MPTCP subflows too, sk_setup_caps() sets it again in
sk_route_caps:

net/core/sock.c:sk_setup_caps() {
    ...
	sk->sk_route_caps = dev->features;
	if (sk_is_tcp(sk)) {
		...
		sk->sk_route_caps |= NETIF_F_GSO;
		...
	}
	if (sk->sk_route_caps & NETIF_F_GSO)
		sk->sk_route_caps |= NETIF_F_GSO_SOFTWARE;
	...
	if (sk_can_gso(sk)) {
		if (dst->header_len && !xfrm_dst_offload_ok(dst)) {
			...
		} else {
			sk->sk_route_caps |= NETIF_F_SG | NETIF_F_HW_CSUM;
    ...
}

NETIF_F_GSO_SOFTWARE includes TSO/TSO6, so sk_can_gso() is true for
SKB_GSO_TCPV4 and SKB_GSO_TCPV6. Only sk_gso_disabled (TCP-MD5/AO) or an
xfrm dst would stop this, and this test sets up neither.

Both zerocopy decisions read sk_route_caps, not the device features:

net/ipv4/tcp.c:tcp_sendmsg_locked() {
    ...
			if (sk->sk_route_caps & NETIF_F_SG)
				zc = MSG_ZEROCOPY;
			else
				uarg_to_msgzc(uarg)->zerocopy = 0;
    ...
}

net/mptcp/protocol.c:mptcp_sendmsg_frag() {
    ...
	zc = dfrag->ubuf && (ssk->sk_route_caps & NETIF_F_SG);
    ...
}

So does this round just run the normal SG zerocopy path again while
printing "sg off"?

The pass condition also can't tell the two paths apart. For tcp and
mptcp, do_test() only runs the tx-rx case with -Z 0 and returns before
the tx-only -Z 1 case. Locally delivered packets already get a COPIED
notification on the SG path, so a broken non-SG fallback would pass the
same way.

The code is the same at the end of the series. Should this round be
reworked so it reaches the non-SG branch, or should the commit message
be changed?

> +	else
> +		echo "SKIP: sg off round (ethtool failed to disable SG)"
> +	fi
> +fi

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796884991.git.tanggeliang%40kylinos.cn
