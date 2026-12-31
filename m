Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696994;
	b=FKXPwi4lrH1IsljvneUB97DoIQ/nQF4OzsJ2oRlx5lvfJzLCtGFX4+diiHKK8WGstDt+
	 AHtuM5wq7CE2EQfvxJCQjIZMf0IZlMqyfwZ21NAJCT0GWNfEcWpEXH5TemcyKFPV9Q/z5
	 WD609hB6HXe+dICShpTTxGcdP5a//bd5TdxBsLAhCx2cka7N5e5qFwbCNynbC2dE9t178
	 Lsx7hvI4BwNK5cuQTsRDeZZ7Lu+ODv8kSaz6CXV8oToiGd+TudaOTtX2sgvsaBHQcyZUO
	 oYTRPjLgnGFx5/CokPH/xMzLaHxlTFUBb8qPYiLqbRQZIdBrGMrv7DLx0EGKvpUrmBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696994;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=f4HAb+DgzKyfrnGkXB33SSkNdgZqySJFCRq33oQ08Ms=;
	b=vbZ+5lCue11emD/gzrW0U0IHbot8FFXD26FUVjdqrIX999rq9XyQodZWxquhT4rfTx8h
	 XVf+MbVzkoYCWeqNwrzPTGl7lHLWWZlnbBxnszOcOv0nqxcSb9LSvT88vBNIGliy3ihuJ
	 20f9/jgzNLx6T5IfMiuSU+L1snEebv5skRG6oiUibwaMuK1T1qNiUKsZxOmKVymnQxFE9
	 6gkgsuzZ2zoRDpDqUWq+6TLt6K59/GxjhOg/GSbZrRkzlDMJA5GtZkAQWXagRldy4yxBr
	 iYXziPHopb2CwObeSkr1og6AHIviO0d13bo7PjqBU+DbGdLC9ayrrdWFhU755Q2iMiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjEl5Mqr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135A3606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 06:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjEl5Mqr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BF6C1F000DB;
	Thu, 31 Dec 2026 06:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696993;
	bh=f4HAb+DgzKyfrnGkXB33SSkNdgZqySJFCRq33oQ08Ms=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jjEl5MqrHArkBrzuFcmGFyxqgaS1wr0HPxFClcASEz1h09HJ7Zr5ZKfcrYAIMTpfF
	 e4uep6e5CF/rqoicNqHeGC+9lEWszjQDYfDTBHO/ZzHn6o0YlLKLUkqnqCOC2N6Pmz
	 RdBowsoM6uYvLfgSoPiXXqZ6cBEOaY5u5T9QcTH/usubUKiQyzwB7GXEzcIDkhmmIp
	 qEOZcmieO3AO90WGolk3+y5ZAfuODNqzJzAxin/XXk+bIgyph6T+SOpyxFB29FmQaN
	 Sj9goncH2GrPwIHWnrgLHMMSQsCUS4IMjcZCiiuiP9KrD23mGR9ECDyzTM2OUc9EXB
	 nEpa4ls8FEdxg==
Subject: Re: [PATCH mptcp-next mptcp-net v10 14/19] selftests: mptcp: join:
 check userspace PM local addr
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 31 Dec 2026 06:03:13 +0000
Message-ID: <179869699314.3131.1616624444563030887@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-14-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-14-446ff86ebfbd@kernel.org>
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
  (tools/testing/selftests/net/mptcp/mptcp_join.sh), the new pre-removal…

--

selftests: mptcp: join: check userspace PM local addr

This commit extends two userspace PM subtests in mptcp_join.sh. The first
now checks that local_addr_used is back to 0 once all addresses have been
removed. The second checks that a known local address entry is kept when
creating a subflow fails, and that a new entry is removed in that case.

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
Can this probe in userspace_tests() tell an old iproute2 apart from a
local_addr_used counter that is wrongly 0?

The comment says the field is only displayed by iproute2 >= 6.5, but
chk_mptcp_info() in the same file notes that ss also hides zero counters:

	# 'ss' only display active connections and counters that are not 0.
	[ -z "$cnt1" ] && cnt1=0
	[ -z "$cnt2" ] && cnt2=0

If SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES is not set to 1, and the kernel
does not increment msk->pm.local_addr_used after the two announcements, ss
omits the field and the grep fails. The 2:0 check is then dropped without a
print_skip.

>  		userspace_pm_chk_dump_addr "${ns1}" \
>  			$'id 10 flags signal 10.0.2.1\nid 20 flags signal 10.0.3.1' \
>  			"signal"
> @@ -4172,6 +4177,7 @@ userspace_tests()
>  		chk_rm_nr 1 1 invert
>  		chk_mptcp_info subflows 0 subflows 0
>  		chk_subflows_total 1 1
> +		chk_mptcp_info local_addr_used 0 local_addr_used 0

In that same case, would this final check find no field, use 0 for it, and
print OK, so that the subtest passes with a broken counter?

It also looks like this check prints OK without measuring anything when
iproute2 is older than 6.5.

A leftover value of 1 after the removals is still caught with a recent ss,
and runs with SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=1 are not affected.

Could the support test use something that does not depend on the counter
value, with a print_skip when the check is not run?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd%40kernel.org
