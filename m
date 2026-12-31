Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696995;
	b=14Txse7AwshMeXGBetwuOzknAqeWkTjq8YSTRupaQp0sL+gxrFylqhzBSyRXVnkHYins
	 HD+7fIMNrqNejucv8HyK2LzHAMvXEvnBwhkPKmUpc1zmhenmfG/ehzi6QSRSAQoTexF52
	 67H246yydcWi1QnIW5aQaSzUIjgzbOlpObWxsWChiKWNlQk5yzP++k0jUVZ109bMVTcUG
	 vs5stGt52Xs6wcrtVBBDLXLWy9kLeUIqtCSGnvs+1qEJKI0Ek0E2KTnV1hD21xfVGR0o2
	 XKuoafcZFhApgbkmZdg0I5Bdq8UDd+p0Te1KjxejQSYLDEIn9Mi9MivL5jyAsyS7poA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696995;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/sQlzBdhsto/36/YsIJbBcyqR9xCmL7Z7eVbPA3/0sY=;
	b=vlzo82hB8yw1QmGapSyp1I32UxhsolnQNhMmJHfbiWnWYh6rY1bJY1j8fUeJMGU7ON45
	 KbijqTjlIMN9A4XipvGslePJ0cGyJa54bppNgeQTh1D65usOz/8PWEyVwYV1o9aT5UnTz
	 6DobUxtKeTD+FAeWXIjUEueiNpPDqPgNQZYfD6z055JwtpReu3LZZMNDoMVednYSfra0v
	 OdGwEtxbUuoaWBf4i1NpEn5U0z17Ktm8m78w6QkaRQ2a3aHjqTj96SfGcYz8OpCIdorGZ
	 wTNxzCOyQVoLFMhrf2qdfvmahNlhUdIzEN9UDK50vpUf2D0eDy8qln1N1+f5cfqPTXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K7HJ6KA/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E35606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 06:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7HJ6KA/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304DB1F00934;
	Thu, 31 Dec 2026 06:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696995;
	bh=/sQlzBdhsto/36/YsIJbBcyqR9xCmL7Z7eVbPA3/0sY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=K7HJ6KA/SEmSuDsz/Ke0bN15qiBODEfodDnoHY18EfEoZGFy+6lAIHyq1g3nQefez
	 HcHclrzklX4mJwt2qTzh0Wob0xfhWJJBEwWIrD65ddT0uz9h3cO/g+D4lYY4Xnh3j3
	 gclvjfwDojOCjFRyMv/wg2v+HVAM/Pfqfh0r1VZ4H5gRhwBC2wn3v6lnmkrtkWWih5
	 AHmKQLfTeFi7cBhxd+2QRD1uomJOZP0SezwNWulq/AKeygQ4TxFLOSEEM+y+ANzT3P
	 wzG4Yx0IznXWXPSPhHf+NhKk7XPCYJBdg2xO9RG30b8THJcClJXBEwxImom6vDscTS
	 UkUOnV+/RCyLw==
Subject: Re: [PATCH mptcp-next mptcp-net v10 18/19] selftests: mptcp: join:
 explicitly remove userspace pm addresses
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 31 Dec 2026 06:03:14 +0000
Message-ID: <179869699478.3131.10494578620253719391@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-18-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-18-446ff86ebfbd@kernel.org>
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

- [Low] In default runs, userspace_pm_has_addr() in mptcp_join.sh hides a
  missing address entry.
- [Low] In the 'userspace pm add & remove address' subtest of
  mptcp_join.sh, only the final cumulative RM_ADDR count is checked…

--

selftests: mptcp: join: explicitly remove userspace pm addresses

This commit updates the userspace PM subtests in mptcp_join.sh now that
address entries stay in the local address list until MPTCP_PM_CMD_REMOVE is
used. The subtests explicitly remove the address IDs after destroying the
subflows, and the expected number of RM_ADDR is adjusted. On older kernels,
where the entry is already gone, the removal is skipped and the previous
expectations are used.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 34d98ae124511..e341537d25032 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -3964,6 +3964,19 @@ userspace_pm_get_addr()
>  	ip netns exec $1 ./pm_nl_ctl get $2 token $tk
>  }
>  
> +# $1: ns ; $2: id
> +# With older kernels, an address was removed with its subflow
> +userspace_pm_has_addr()
> +{
> +	[ -n "$(userspace_pm_get_addr $1 $2 2>/dev/null)" ] && return 0
> +
> +	if mptcp_lib_expect_all_features; then
> +		print_check "addr ${2} kept after rm_sf"
> +		fail_test "addr not found"
> +	fi
> +	return 1
> +}

[Severity: Low]
Should userspace_pm_has_addr() in mptcp_join.sh leave a trace when the entry
is missing and SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES is not set to 1?

In that case it returns 1 without printing anything, and both callers in
userspace_tests() fall back to expectations that pass:

  - "userspace pm add & remove address": rm_addr_nr stays at 1, the dump
    only shows ID 20, and chk_rm_nr 1 1 invert passes.

  - "userspace pm create destroy subflow": the removal is skipped, the dump
    is empty, and chk_rm_tx_nr 0 and chk_rm_nr 0 1 pass.

The dump checks are then still labelled "after rm_addr 10" and
"after rm_addr 20", although no removal was issued for these IDs.

The fallback for older kernels is described in the commit message, but a
newer kernel dropping the address again on MPTCP_PM_CMD_SUBFLOW_DESTROY would
look the same in a default run.

Could the "addr ${2} kept after rm_sf" check always be printed, with
print_ok, print_skip or fail_test depending on the result? The
userspace_pm_chk_dump_addr() and userspace_pm_chk_get_addr() helpers already
call print_skip when the feature is not available.

[ ... ]

> @@ -4169,12 +4183,16 @@ userspace_tests()
>  		userspace_pm_chk_get_addr "${ns1}" "20" "id 20 flags signal 10.0.3.1"
>  		userspace_pm_rm_sf $ns1 "::ffff:10.0.2.1" $MPTCP_LIB_EVENT_SUB_ESTABLISHED
>  		wait_event ns2 MPTCP_LIB_EVENT_SUB_CLOSED 1
> +		if userspace_pm_has_addr $ns1 10; then
> +			userspace_pm_rm_addr $ns1 10
> +			rm_addr_nr=2
> +		fi
>  		userspace_pm_chk_dump_addr "${ns1}" \
> -			"id 20 flags signal 10.0.3.1" "after rm_sf 10"
> +			"id 20 flags signal 10.0.3.1" "after rm_addr 10"
>  		userspace_pm_rm_addr $ns1 20
>  		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 2
>  		userspace_pm_chk_dump_addr "${ns1}" "" "after rm_addr 20"
> -		chk_rm_nr 1 1 invert
> +		chk_rm_nr ${rm_addr_nr} 1 invert

[Severity: Low]
Can this cumulative check in userspace_tests() still catch a RM_ADDR sent too
early, by the subflow destroy instead of by the explicit removal of ID 10?

The current kernel doesn't do that, but if a later change sent the RM_ADDR
for ID 10 during MPTCP_PM_CMD_SUBFLOW_DESTROY while keeping the local entry,
the sequence would be:

  userspace_pm_rm_sf $ns1 ...
      RM_ADDR sent for ID 10, the counter in ns2 is 1

  userspace_pm_has_addr $ns1 10
      entry found, rm_addr_nr will be set to 2

  userspace_pm_rm_addr $ns1 10
      nothing sent, the counter in ns2 is still 1

  userspace_pm_rm_addr $ns1 20
      RM_ADDR sent for ID 20, the counter in ns2 is 2

The explicit removal of ID 10 would send nothing because the announcement is
already gone and no subflow uses the address:

net/mptcp/pm_userspace.c:mptcp_userspace_pm_remove_addr_entry() {
	...
	if (mptcp_pm_announced_remove(msk, &entry->addr))
		anno_nr++;
	else if (!mptcp_pm_has_subflow_saddr(msk, &entry->addr))
		return;
	...
}

wait_rm_addr() doesn't report an error when the counter has not changed after
its last iteration, so the test would pass with the expected total of 2. The
previous expected value of 1 would have failed here.

Would it make sense to check that the MPTcpExtRmAddr counter in ns2 is still
0 before calling userspace_pm_rm_addr $ns1 10?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd%40kernel.org
