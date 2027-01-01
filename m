Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802254;
	b=y77R5q+NGGgAAW+cwhUvdkB93LGFPjSILEkntn676Wq8IYI/cNt7DT2VutbJt0wSlOV6
	 l+BHTruby4cTS1AzrKTARiIFcZUCUd9BMH3n/3YXibmOnw3U5alrSlCzJbUzeHDxLqwGU
	 MzFR8oHmMC6cT/I/Pc6x46NZAwBXJoSzLcLt4kVnTf/cxVCOh6uQgOAm0Ns52E4VV78Fj
	 bPKlr3nfJU10jqiea7WPUMrQUOllGpEY/sKDdsikUTJZrHclz5hKVAQ6yRJgioMwmF+1L
	 tWmbTdsBvZ4Q+kSsMlD8KQR0a7NnTXLRvJO1GpfCN9dFH5wtyHllKxqQ+Fdl2Dxe/DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802254;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=T2OmjnfAgLjfnrTaVkzsbc1S3h6H8Y1TnyIk5H1DBMg=;
	b=p9cB3BW2vQyTxu0NMtSBw0nqdH924Upb/j6NvM3wKxej31q9wAw03equOM0ZzHNVRn+b
	 QrgY9G/Nx7StWQGUvMoAU2Tcx49NTU8vdb17AJTewxRaI/fRiy49GUlNdtSuNsygolr5V
	 j52lSWX3bYyWCbNVBP/lCoU8T8yvsShdEyBWLQNXvFGL75MZ5wEwgJzInqtND2+7rLLQ/
	 2WwPphJHIG2XIc9UZYZvCECACpvQhT97yzqEsGWGinEE7xgyWYd+TXRzVioIAtVO4D3ZA
	 7ZqrNxrSrIYnGUmrcju0yAL4isg/UfG3RhAY+No72GEQWE5X1mQ5Xuf9796djTx6nLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlGTRmfF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F059606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlGTRmfF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B8AE1F000D3;
	Fri,  1 Jan 2027 11:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802254;
	bh=T2OmjnfAgLjfnrTaVkzsbc1S3h6H8Y1TnyIk5H1DBMg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PlGTRmfFkL56+WXYjx8F3BVAHeNrFZ61wg/FWMRhvzca74LIR+CA0XoNYJ4bgA6Ki
	 NA1c307nap7FSZZF8mq79ooVQxwZEt0U7HEQv33aLHMuwnp5xO66ZO/K24A/JW84dG
	 x5I/CYu+LlniXxxtseCk20ufX/scGZFvr7SFGwfizTvwr/vYJxU3M4brs7KMOj6B0O
	 Pn9Mgqz176k90SLH1HzvF33Vt1mzPFLWOkqdmNI5YlTjtfJDISFviRj51wBze5BWS5
	 luakZukbwcBQtCXYq/faQA5iEtO6h+6ElzQl52EXVTmdlBrKHGVd8bqMPjcMRaBzry
	 ccf8r4iESoo4Q==
Subject: Re: [PATCH mptcp-next mptcp-net v11 16/21] selftests: mptcp: join:
 check userspace PM local addr
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:33 +0000
Message-ID: <179880225364.3131.18349724976647747180@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-16-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-16-22f201fcdea3@kernel.org>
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
  (tools/testing/selftests/net/mptcp/mptcp_join.sh:4160-4164), the new…
- [Low] In the 'userspace pm create destroy subflow' subtest of
  userspace_tests()…

--

selftests: mptcp: join: check userspace PM local addr

This commit extends two userspace PM subtests in mptcp_join.sh. The "add &
remove address" subtest now checks the local_addr_used counter before and
after the removals, and the "create destroy subflow" subtest now checks that
local address entries are kept or removed as expected when a subflow cannot
be created.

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
Can this guard in userspace_tests() hide the failure it is meant to catch?

The comment treats a missing local_addr_used field as a sign of an older
iproute2, but chk_mptcp_info() in the same file says a missing field can also
mean the counter is 0:

	# 'ss' only display active connections and counters that are not 0.
	[ -z "$cnt1" ] && cnt1=0
	[ -z "$cnt2" ] && cnt2=0

If that comment is accurate, and local_addr_used is wrongly reported as 0
after the two announcements, a recent ss prints nothing and the grep fails.
The check for the value 2 is then skipped without any skip or failure message,
unless SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES=1 is set.

The final check after the removals would not notice either, because the missing
field is converted to 0 and matches the expected value:

	chk_mptcp_info local_addr_used 0 local_addr_used 0

It would also print OK with an iproute2 version that never displays this
field.

This needs the reported value to stay at 0 throughout, for example if
mptcp_diag_fill_info() stopped exporting the counter. Losing only the
increment in mptcp_userspace_pm_append_new_local_addr() would still be caught,
as the u8 counter would wrap on the removals.

Would it make sense to use a probe that does not depend on the value of the
counter, such as the iproute2 version, or to print an explicit skip message?

>  		userspace_pm_chk_dump_addr "${ns1}" \
>  			$'id 10 flags signal 10.0.2.1\nid 20 flags signal 10.0.3.1' \
>  			"signal"

[ ... ]

> @@ -4203,7 +4212,9 @@ userspace_tests()
>  		chk_mptcp_info subflows 0 subflows 0
>  		chk_subflows_total 1 1
>  		# check counters are not affected by errors at creation time
> -		userspace_pm_add_sf $ns2 10.0.12.2 10 2>/dev/null
> +		userspace_pm_add_sf $ns2 10.0.12.2 10 2>/dev/null &&
> +			fail_test "unexpected subflow from 10.0.12.2"
> +		userspace_pm_chk_dump_addr "${ns2}" "" "after error"
>  		chk_mptcp_info subflows 0 subflows 0
>  		chk_subflows_total 1 1

[Severity: Low]
This isn't a bug, but should local_addr_used be checked here as well?

The comment in userspace_tests() says the counters are not affected by errors
at creation time, but after the failed creation from 10.0.12.2 with ID 10,
only the address dump, subflows and subflows_total are verified.

The same error path also modifies local_addr_used on ns2:

mptcp_pm_nl_subflow_create_doit()
   mptcp_userspace_pm_append_new_local_addr()
      msk->pm.local_addr_used++;
   __mptcp_subflow_connect()        <- fails
   mptcp_userspace_pm_delete_local_addr()
      msk->pm.local_addr_used--;

The current code does the decrement correctly. If it was lost, the counter
would stay at 1 while the dump is empty and both subflow counters match, so
the subtest would still pass.

At this point in the series, the decrement is also exercised by the subflow
destroy path in the "add & remove address" subtest. The later commit "mptcp:
pm: userspace: keep addr on subflow destroy" removes that call, which leaves
this error path as the only caller of mptcp_userspace_pm_delete_local_addr(),
with no check on the counter.

Could something like this be added after the failed creation?

	chk_mptcp_info local_addr_used 0 local_addr_used 0

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
