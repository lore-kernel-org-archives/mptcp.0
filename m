Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249030;
	b=tdWQEIH3gdhcLcy92ukfCU7XjCcuItryIuzwi+jFM19IJXUGKKvMu4iqBrzt9BZEfU9L
	 yvUoKy+vnt1IloujQkyA+nMeTAj7MHKdb9S8rPbWTyB0Tsjljs6UqRn7V6YRhU6U1rd2P
	 DgNRzgmk1GxviaFuM0PN6vJ+u4V1M2n6SbBAZvsOnlkqVZB2w9BWprilkJ4gER+bPBxtR
	 EZQPLnkJo1mGpR0rPAsZ2zaMQNFHH3obS6DUfvMrFUjl77pm4I3qOGPXdfBI2u9efbHHj
	 8QpLH1u5c2sNJNUEGfn68UeUfEvzhzOML3Dw5EYxvzvS6ACwXiNH10lsj9LRTu1u32Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249030;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fhhYcdYO/BelZXorfa+BoLCXxP7qF0I47DDsNxL3Uzg=;
	b=kKazdd+iMErydEpPPw3PJ7wfYat6QU/O0H7z/rTCXOd0KwcuNep0/g2aCU0th4ufSlcb
	 is/8fI4v/vbYxKKusowG4f0OrDTYCm6rpeZH+TxFlXTQL9yx4TPCSux3zZ/XM0kLrgLZg
	 qvi8NIOrc3l3Y3NPZeCklBzu/3u2Yrs7JLu9FwerN0Xyq8j4lANrXi3k3AptaFFPCYhOa
	 RMpNIUy83qfXxOZHdNI0AcknXCU3KvfDHoAIZAeVTHd9aRZFY+UQ4lGsdCgoa+qJUCUTc
	 QkA9HTSCPWEvaZij+ECMAE8kr0l5ZFLAcpwEM31kPLBUGkLNscWqc/gWfkkOCqsXnmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQWqmiis;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9605606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQWqmiis
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A4241F000E4;
	Sat, 26 Dec 2026 01:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249030;
	bh=fhhYcdYO/BelZXorfa+BoLCXxP7qF0I47DDsNxL3Uzg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gQWqmiisn2HJ5hROWKmHgT2LS3NWlaHcWYM98ob8JKU0IB638gfBKVpn1nMZ87jfY
	 d1PXsiLTFEusFEkVm9GrH73P+lJUcWGSTnvbVuaHSOYFNx3VKwR6vloW8d4E/UP39M
	 h+Aale3y33BGXDmlPMwkhz1oTi4jDFtJhyQcG4Ca8lQ5gzsyzrT6Dt/86U9M7rblR0
	 OjkJWEdfYbPkd0Y83qDSJ+wIHyhJ5yfA41uxN+vm37BTlGwcFf7ddB8+YktnBgeIH0
	 rZAOK9bwI59hVDUQL3ejLnMMcuNjZgB41lZYAJfpqndHn/affSFCMTV4wBYY9Te4xr
	 gXlYz0M69DiUQ==
Subject: Re: [PATCH mptcp-next mptcp-net v9 14/19] selftests: mptcp: join:
 check userspace PM local addr
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 01:37:09 +0000
Message-ID: <179824902999.3131.7968336362745835369@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-14-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-14-b2d3d2611e5b@kernel.org>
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

- [Low] In userspace_tests()
  (tools/testing/selftests/net/mptcp/mptcp_join.sh), the new…

--

selftests: mptcp: join: check userspace PM local addr

This commit extends two userspace PM subtests in mptcp_join.sh. The first now
checks that local_addr_used is back to 0 once all the addresses have been
removed. The second checks that a local address entry is kept after a failed
subflow creation if it was already known, and removed otherwise.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 605991b908f6d..34d98ae124511 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -4157,6 +4157,11 @@ userspace_tests()
>  		chk_mptcp_info subflows 2 subflows 2
>  		chk_subflows_total 3 3
>  		chk_mptcp_info add_addr_signal 2 add_addr_accepted 2
> +		# only displayed by iproute2 >= 6.5
> +		if mptcp_lib_expect_all_features ||
> +		   ss -N $ns1 -inmHM | grep -q local_addr_used; then
> +			chk_mptcp_info local_addr_used 2 local_addr_used 0
> +		fi

[Severity: Low]
Can this probe in userspace_tests() tell an ss that does not support
local_addr_used from a kernel that reports 0 for it?

The comment in chk_mptcp_info() says that ss hides counters that are 0, and a
missing value is then converted to 0:

tools/testing/selftests/net/mptcp/mptcp_join.sh:chk_mptcp_info() {
    ...
	# 'ss' only display active connections and counters that are not 0.
	[ -z "$cnt1" ] && cnt1=0
	[ -z "$cnt2" ] && cnt2=0
    ...
}

If the kernel wrongly reported 0 after the two addresses were announced, the
grep would not match. Unless mptcp_lib_expect_all_features is true, the 2:0
check would then be skipped with nothing in the output, as there is no else
branch.

The check added after the removals is not guarded:

	chk_mptcp_info local_addr_used 0 local_addr_used 0

With an iproute2 older than 6.5, would this one always print [ OK ] without
having observed the counter?

With a recent iproute2, the missing decrement targeted by this series is still
detected, as the counter stays above 0 and is displayed.

Would it make sense to print a skip message in an else branch, and to put the
final check under the same condition? Another option might be to read the
counter with a tool that also prints zero values, like print_info_msg() in
mptcp_diag.c does:

	printf("local_addr_used:       %u\n", info->mptcpi_local_addr_used);

>  		userspace_pm_chk_dump_addr "${ns1}" \
>  			$'id 10 flags signal 10.0.2.1\nid 20 flags signal 10.0.3.1' \
>  			"signal"
> @@ -4172,6 +4177,7 @@ userspace_tests()
>  		chk_rm_nr 1 1 invert
>  		chk_mptcp_info subflows 0 subflows 0
>  		chk_subflows_total 1 1
> +		chk_mptcp_info local_addr_used 0 local_addr_used 0
>  		kill_events_pids
>  		mptcp_lib_kill_group_wait $tests_pid
>  	fi

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b%40kernel.org
