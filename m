Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158461;
	b=T1tM1TUUHsIDw8JwwYDanS3YbLLJHV9nh9PtXuvx6iUKc50gRCeDaQDqqc07CEixZ3sm
	 5QrMl3Mas6nCvF2u+vkerVDx4saTLNvhSQtq7guCczZ4eBAXZtyYPIMpEd4g9CgFLnl5f
	 DrgvriwglXMVBdbwauPDMLb9FSoHMinQ0j2EpXhjBzMh/n8Vhzeo5Hb2eULntsNeKPFSy
	 FbkV7vq6A0/qwe+x44c8F6Si3dLYL+wltZOWemYtmONeeqo30NK0roxPwbaWxZykfJRKQ
	 cuR4f98VbUUNRiJkhi0lyUcgLbVpGZvGWXpNhRxPQeBt5+/t1uVxzsAqG7s+FJRFeXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158461;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UXoOg25ufgcAdjUChHaTASoeLen7Q33OJI+El6JYMOc=;
	b=hbYfquLFHeg1l2fz0o7lMT+/ZJhOLgvoRoD0OcmTZ5pG/8t3pL4AAQP+CPxSZP8htlL4
	 c9Wk9V6VMw7nEtf5VBKLo8hJ5v0Yakdbw4a7SfgHiQVjAp2Asum36NCNA30yvmng0HA/d
	 5uWBJkn6eEu+G2GyPjORwHgQCNBYLKS2GRAFZ11sE7V01UBHbGeYRXyQiXwNgVXqpbJJl
	 WARkenANHTXmOMYUYGq26w5r5SAUz81xReo0DVTHgUlVdo40C32npCIDM+3mwjyLWUvjo
	 BinLspo2U/y3HfAC4FdFREYEXLYcQMmGY+ISdLsyABlN748lQsAvpAiiXlQmUBCWeag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X59TGbJh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6941606A321
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 00:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X59TGbJh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42FD21F000DE;
	Fri, 25 Dec 2026 00:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798158461;
	bh=UXoOg25ufgcAdjUChHaTASoeLen7Q33OJI+El6JYMOc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=X59TGbJh0VVbabPAq0vwdC2lGPA70cYd0IlCv3TeQxdxTlx4ZnNRAzCmKB2DptS2F
	 0tCwvaGSHfM+v7l22c8H2l/inCXuwscSDC6tgi10INrsaHEQ5TJv7VPXZJ0MluE2yx
	 SqyuVR8ZyxIdeXQmqlPQABeFwdWGUlK2gd7VE5efigrWlQ+1sg+k+ZR8CLQaMoYscp
	 1qcsxDgM1Sz+D4vzsPba/gHJXVZERmD/X5zIQ2K8iKcJs84lONw3Idd2YHyqlKQxVy
	 9XXlC2tonazF4uoTqswOOkcJvFO5uorbwIts1TNr3AGHY3MWrAoVy/9XPus4NbtVV6
	 x6DICR1AlGsIg==
Subject: Re: [PATCH mptcp-next v7 5/9] selftests: mptcp: join: adapt to MPJ
 rejected earlier
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 25 Dec 2026 00:27:40 +0000
Message-ID: <179815846085.3131.10473711959532500067@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-5-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-5-b2675bf64324@kernel.org>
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

- [Low] In chk_join_nr()
  (tools/testing/selftests/net/mptcp/mptcp_join.sh), the existing SYN-…

--

selftests: mptcp: join: adapt to MPJ rejected earlier

This commit adapts the MPTCP join selftests to MP_JOIN requests being rejected
when the SYN is received, tracked with the new MPJoinDisallowed counter. It
also tolerates joins rejected after the SYN+ACK, either because the early
check is racy or because an older kernel is being tested.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 8ba3b00bf1e4c..1656bc7eed4a4 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -1613,6 +1615,23 @@ chk_join_nr()
>  	fi
>  
>  	with_cookie=$(ip netns exec $ns2 sysctl -n net.ipv4.tcp_syncookies)
> +
> +	# Racy early reject with accepted joins: if missed, rejected after the
> +	# SYN+ACK, as on old kernels without this counter, except with cookies.
> +	if [ "${disallowed}" -gt 0 ]; then
> +		count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinDisallowed")
> +		if [ -z "${count}" ]; then
> +			syn_rej=$((syn_rej + disallowed))
> +			[ "${with_cookie}" = 2 ] ||
> +				syn_ack_nr=$((syn_ack_nr + disallowed))
> +		elif [ "${ack_nr}" -gt 0 ] &&
> +		     [ "${count}" -lt "${disallowed}" ]; then
> +			syn_rej=$((syn_rej + disallowed - count))
> +			syn_ack_nr=$((syn_ack_nr + disallowed - count))
> +			disallowed=${count}
> +		fi
> +	fi
> +
>  	count=$(mptcp_lib_get_counter ${ns2} "MPTcpExtMPJoinSynAckRx")
>  	if [ -z "$count" ]; then
>  		rc=${KSFT_SKIP}

[Severity: Low]
Should the existing SYN cookies leniency on MPJoinSynAckRx, just below this
block in chk_join_nr(), still apply when the MPJoinDisallowed counter is
available?

    if [ "$with_cookie" != 2 ] || [ "$count" -le "$syn_ack_nr" ] || [ "$count" -gt "$syn_nr" ]; then

The "subflows limited by server w cookies" subtest in syncookies_tests() now
uses:

    join_disallowed=1 \
        chk_join_nr 2 1 1

If MPJoinDisallowed is 1, the new block leaves syn_ack_nr=1 and syn_rej=0.
With tcp_syncookies=2, an MPJoinSynAckRx value of 2 is then accepted without
an error, because it is greater than syn_ack_nr and not greater than syn_nr.

That means 2 SYNs, 1 early reject and 2 SYN+ACKs would pass the check, while
the commit message says that no SYN+ACK is sent for a disallowed join. In
net/mptcp/subflow.c, subflow_token_join_request() also returns NULL right
after incrementing MPTCP_MIB_MPJOINDISALLOWED, so such a join should not
produce a SYN+ACK.

The new block already adjusts syn_ack_nr for joins rejected after the SYN+ACK
when the counter exists.

Could this leniency be limited to kernels where MPJoinDisallowed is missing?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324%40kernel.org
