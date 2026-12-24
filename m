Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075398;
	b=D26D3YGMW7xFIpwaZR5MukQvSpDl1oMKsmpg4zl/I2Lo35vpLp9yy8lqPP0Xr5d1+nKK
	 GhQneR4wW1gKm0x87hTseqoUBT2P57ltUDsjsfeUM8CHR5X3ESQnbWtiYLFaorc3661c1
	 Vg14m4BQf1AnXThe9EfjTqJijeqT7kpq+EnBUIQp3A31Hin02Wj4YT0c/zOExjGiPYQA1
	 HV/LFUkloS17PGiNlVFm0IpbplfP3GxwgC+oqGqktys+KMfA5l9KLxDuVScmRJhgodPLX
	 XTJReO/+yftVjDk3s3ztOkgCWHWAOlaHxwXHPUuvj7nUAfqZa+RTbPRhjyZu4ukETbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075398;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KbYX4to7AQ8wUtv/1rZKNZKMFJvPgpfH+c4TogLz18s=;
	b=TIOhy4LuRw9pURJnWqko/DqMJWYUVRuJTmWxM9lSBss8u7jZ8lbO+JKOnDavWqrT/sMK
	 mgYCzT4xGoDM0u0mC7yRfYb/0FU/2WIKGK4x+D0icnq6ni3q1V1NSuBvafoUyEJyoOWQ5
	 C9Uu87ArOYI7S/NTfgfnvGmtfJhjXhxpwsjniDJL3oqTJYLBdLIdStJ4ztnkuW/UouGBy
	 NAHVamRdTYxSpnAyxLZsUjWhbXS6nxjAsvomVvh8o4AE5wP5RQ9IJsDujclf8XPbilW6y
	 YEZuVulMqLFjNp/NwiZYuc3DPnSJuGXNd3/LAlEAJTn9XgI3F4ck0kYJbCoDKqvSB/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVX+pPGW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205FC606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 01:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVX+pPGW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 907491F000DE;
	Thu, 24 Dec 2026 01:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075397;
	bh=KbYX4to7AQ8wUtv/1rZKNZKMFJvPgpfH+c4TogLz18s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bVX+pPGW6xuHRmtL2oUs3Nkprns52Ti5iS2n/HXoxmFMErc36R7lzbMMBeykSjxJC
	 1S80w1UGT4LWue1wnRIZ1AeeRkIGSKzfntJ4eZ/BTXCYQYlxpvocPgtOFMFtVInUtA
	 z1NLPmyXsBFfs1c45C7fvGy+lDZ6im45ia7Ksx71mEWw3FBVgwIS82A18YYob2sepB
	 nBrzGWpUTkOgW2cycepjERqFzNNjr0LDENxIyxkGPf6qSZKbzgIX5TIRqLvK5m5qDB
	 xyB0TvUm9r9gBxWLXX6++uPVAGiO+ZyMxdCCTPYUPGJzFx1nyKaIvWK8f7t0jNIdcB
	 OPsdr9YtUi0sQ==
Subject: Re: [PATCH mptcp-next v19 6/7] selftests: net: msg_zerocopy: add
 mptcp support
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Thu, 24 Dec 2026 01:23:17 +0000
Message-ID: <179807539712.3131.858545278886862169@kernel.org>
In-Reply-To: <fe4c76fbc1f6e65e9f436656e634556ab51489c0.1797932095.git.geliang@kernel.org>
References: <fe4c76fbc1f6e65e9f436656e634556ab51489c0.1797932095.git.geliang@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new "sg off" round in
  tools/testing/selftests/net/msg_zerocopy.sh never reaches the socket-…
- [Low] The commit author is 'Geliang Tang <geliang@kernel.org>', but the
  only Signed-off-by is 'Geliang Tang <tanggeliang@kylinos.cn>'.

--

selftests: net: msg_zerocopy: add mptcp support

This adds "mptcp" and "check" modes to msg_zerocopy. With them the
selftest can run MSG_ZEROCOPY over MPTCP after probing for MPTCP and
SO_ZEROCOPY support. The shell wrapper runs MPTCP over IPv4 and IPv6.
For TCP and MPTCP it adds one more zerocopy round with device SG
disabled through ethtool.

> Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author is Geliang Tang <geliang@kernel.org>
and the only Signed-off-by is Geliang Tang <tanggeliang@kylinos.cn>.

checkpatch reports this as FROM_SIGN_OFF_MTCH. The other patches in the
series have the same mismatch.

Could the From: address get a sign-off, or be changed to match the
existing sign-off?

> diff --git a/tools/testing/selftests/net/msg_zerocopy.sh b/tools/testing/selftests/net/msg_zerocopy.sh
> index 28178a38a4e7b..9d3a51ea75df5 100755
> --- a/tools/testing/selftests/net/msg_zerocopy.sh
> +++ b/tools/testing/selftests/net/msg_zerocopy.sh

[ ... ]

> @@ -158,4 +193,19 @@ do_test() {
>  do_test "${EXTRA_ARGS}"
>  do_test "-z ${EXTRA_ARGS}"
>  
> +if [[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]]; then
> +	# Exercise transmit without device SG. Software GSO can still set
> +	# NETIF_F_SG in sk_route_caps for TCP and MPTCP subflows.
> +	if ip netns exec "${NS1}" ethtool -K "${DEV}" sg off 2>/dev/null &&
> +	   ip netns exec "${NS2}" ethtool -K "${DEV}" sg off 2>/dev/null; then
> +		echo -e "\nipv${IP} ${TXMODE} sg off\n"
> +		do_test "-z ${EXTRA_ARGS}"

[Severity: Low]
Can this round ever reach the non-SG zerocopy fallback in the kernel?

For every TCP socket, MPTCP subflows included, sk_setup_caps() in
net/core/sock.c forces NETIF_F_GSO. Because sk_can_gso() is then true,
it adds NETIF_F_SG back no matter what dev->features says:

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
		...
			sk->sk_route_caps |= NETIF_F_SG | NETIF_F_HW_CSUM;
    ...
}

The only ways around this are sk_gso_disabled (MD5/AO, which MPTCP
cannot use) or an xfrm dst with header_len and no offload. So with
"ethtool -K veth0 sg off", this check in mptcp_sendmsg_frag() still
comes out true:

net/mptcp/protocol.c:mptcp_sendmsg_frag() {
    ...
	zc = dfrag->ubuf && (ssk->sk_route_caps & NETIF_F_SG);
    ...
}

As a result, this round never runs the !zc branch, where the ubuf is
kept without SKBFL_PURE_ZEROCOPY, tcp_wmem_schedule() is used, and
cleanup relies on __pskb_pull_tail()->skb_zcopy_clear(). TCP's
equivalent "!(sk_route_caps & NETIF_F_SG) -> zc = 0" path is not run
either. Using "ethtool -K gso off" would not help, since NETIF_F_GSO is
forced for TCP sockets regardless of device features.

The round also reuses the tx-rx "-Z 0" expectation. With local delivery
the data is always reported as copied, so the check cannot tell which
send-side path was taken.

The round does still exercise device-side linearization or software
segmentation of zerocopy skbs in validate_xmit_skb(). However, a
regression in the socket-level non-SG fallback added earlier in the
series would not be caught, even with MSG_ZEROCOPY_REQUIRE_SG_OFF=1. The
follow-up commit "selftests: mptcp: cover msg_zerocopy test" exports
that variable.

Should the comment say SG always stays set in sk_route_caps here, rather
than that it "can" stay set? And could the commit message be clearer
that this round does not cover the non-SG zerocopy fallback?

> +	elif [[ "${MSG_ZEROCOPY_REQUIRE_SG_OFF:-}" == "1" ]]; then
> +		echo "FAIL: sg off round (ethtool failed to disable SG)"
> +		ret=$ksft_fail
> +	else
> +		echo "SKIP: sg off round (ethtool failed to disable SG)"
> +	fi
> +fi
> +
>  [[ "$ret" == "0" ]] && echo "OK"

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797932095.git.geliang%40kernel.org
