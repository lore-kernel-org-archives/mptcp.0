Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555451;
	b=NgW4MicE/gKVilu8h3LvIHYLPwi1K5AogC3xijD3VJIJN1tFxbHf1wzFMQTBMEwozvkt
	 b/3KymlU3WrmGIe7wtmYJSS/ql3KIVsqqx+oNsyB4WBSEFWFlQ7w8N0soIekRDsiLXF5S
	 tTtfku8uBU3q5tb0OCZDWsHttUJeD87W+OhupUcAuYx1Vf7jhkyMkkVr3rz41X/2bJMPS
	 Fdr/hJh0ZUnFHFeAt4C7PqWS21pQBYuyRcXW8dFcsu84qCiySMnGMqr3iOFq9nkJdxW+p
	 WQZH/gZaa/YTzZncnp00aicFrvMpviHC4e1ZstzKQ0qOZMvLXF305+fP26JMn4YCQWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555451;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xlrPgvuKkYHbnFsksClmVa3rtb9xEK7YL+d16p1TSnw=;
	b=hcaSPBnnj8LPDlWqGG3bJxQQG/kkFO4azLzLV+k3H1Ni2WcJDVR9AsvQfyEf4UoaoUBX
	 jZkKUzdzDt4j3EsP2V65a4o+XhncmLXFpzLNMje3WHbfkcVoSDKiJg5eGr62yBC6R/xU8
	 z8sFpWTBh6XpNANMBcokMytggPm/+4UYZzXwe0naalpP0Hojmb+flKEZk7Zo8bUEhYwrc
	 ryhgA+7EIRV6urva8R2BW8nOtrqee82RUHn/1gpcxrYMLoZhmsJfHWfks2P7lKhQoVbkr
	 LW777+hu2TM5JiP2/fHPO7nkucHepJV8tunf6Sg9obUtKmkP5QRvakLlyTH/KH3U1Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwrD8wfh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DF6606A31D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 00:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwrD8wfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11E4A1F00AC4;
	Fri, 18 Dec 2026 00:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555451;
	bh=xlrPgvuKkYHbnFsksClmVa3rtb9xEK7YL+d16p1TSnw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bwrD8wfhS8gXancnOTLCtCQx0dI779mzF6khgWxJY/TWASupsA3Rms/zDO5RNxMW0
	 m2CWu52WnU0YMBx+xzYKcX62QUFYQmtdQ1k+3D2NEXwxu8kvI8NRA4zjUa/1NXtHhU
	 o7IHTwGGJ7EEBCP5M/V9Dby49xNOzc1A90lIN38fAj8oXcT+Z71AfBYRqQYr5rk00B
	 yCozjSjcP9EvXx3x/Deoe7nuqHlUfinZ5htGdBITD7yRmymzQc4g3rUt32+dzEX2Vm
	 Yw/F2WzG4PFWF/ehg3pUGsEVzIhRvyZssrNfnSgy8isafx+m9tRUxkFTLlmhGIRCX+
	 qRdrAuQLYA2cg==
Subject: Re: [PATCH mptcp-next mptcp-net v5 11/12] selftests: mptcp: join:
 explicitly remove userspace pm addresses
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 18 Dec 2026 00:57:30 +0000
Message-ID: <179755545065.3145.6374516150659301583@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-11-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-11-df1a58dd66f9@kernel.org>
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

- [Medium] The new expectations in the "userspace pm add & remove
  address" test in mptcp_join.sh only hold on a kernel that includes the…
- [Low] In mptcp_join.sh userspace_tests(), the adapted tests never check
  the behaviour they were adapted for: that an address entry survives…

--

selftests: mptcp: join: explicitly remove userspace pm addresses

This commit updates the userspace PM tests in mptcp_join.sh for the new
behaviour, where destroying a subflow no longer removes its address
entry. It adds explicit userspace_pm_rm_addr() calls and a "nowait"
option for the case where no RM_ADDR is sent. It also changes the
chk_rm_nr expectations to match.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 938a899858f61..457b5aa10cbd7 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -3882,7 +3882,7 @@ userspace_pm_rm_addr()
>  
>  	cnt=$(rm_addr_count ${peer})
>  	ip netns exec $1 ./pm_nl_ctl rem token $tk id $2
> -	wait_rm_addr ${peer} "${cnt}"
> +	[ "$3" == "nowait" ] || wait_rm_addr ${peer} "${cnt}"
>  }
>  
>  # $1: ns ; $2: addr ; $3: id
> @@ -4163,11 +4163,12 @@ userspace_tests()
>  		userspace_pm_chk_get_addr "${ns1}" "10" "id 10 flags signal 10.0.2.1"
>  		userspace_pm_chk_get_addr "${ns1}" "20" "id 20 flags signal 10.0.3.1"
>  		userspace_pm_rm_sf $ns1 "::ffff:10.0.2.1" $MPTCP_LIB_EVENT_SUB_ESTABLISHED
> +		userspace_pm_rm_addr $ns1 10
>  		userspace_pm_chk_dump_addr "${ns1}" \
>  			"id 20 flags signal 10.0.3.1" "after rm_sf 10"
>  		userspace_pm_rm_addr $ns1 20
>  		userspace_pm_chk_dump_addr "${ns1}" "" "after rm_addr 20"
> -		chk_rm_nr 1 1 invert
> +		chk_rm_nr 2 1 invert

[Severity: Medium]
Will this test fail, rather than skip, when it runs on a kernel without
"mptcp: pm: userspace: drop delete_local_addr helper"? That covers
current stable kernels.

On those kernels, mptcp_pm_nl_subflow_destroy_doit() still does:

	spin_lock_bh(&msk->pm.lock);
	mptcp_userspace_pm_delete_local_addr(msk, &addr_l);
	spin_unlock_bh(&msk->pm.lock);

So userspace_pm_rm_sf $ns1 "::ffff:10.0.2.1" has already deleted ID 10
by the time the new userspace_pm_rm_addr $ns1 10 runs. That call then
fails in mptcp_pm_nl_remove_doit() with "address with id %u not found".

userspace_pm_rm_addr() ignores the pm_nl_ctl exit status. It still
spends about 1s in wait_rm_addr().

Only the RM_ADDR for ID 20 is sent, so chk_rm_nr reports "got 1
RM_ADDR[s] expected 2".

Elsewhere in this file, checks that depend on kernel behaviour are
guarded with continue_if mptcp_lib_kallsyms_has ... or
mptcp_lib_kversion_ge. Would a similar guard work here?

There is also an ordering problem. The kernel change and this selftest
change are in separate commits. With only "mptcp: pm: userspace: drop
delete_local_addr helper" applied, the old mptcp_join.sh fails:

  "after rm_sf 10" dumps IDs 10 and 20
  "after rm_addr 20" is not empty
  "after rm_sf 20" is not empty

Whichever way the two commits are ordered, the selftest fails at one of
them. Neither commit message mentions this.

The kernel commit also has no Fixes: tag, so it won't be backported
along with this test.

Could the two commits be squashed, or the breakage at least noted in the
commit messages?

[ ... ]

> @@ -4193,6 +4194,7 @@ userspace_tests()
>  			"subflow"
>  		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
>  		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
> +		userspace_pm_rm_addr $ns2 20 nowait
>  		userspace_pm_chk_dump_addr "${ns2}" \
>  			"" \
>  			"after rm_sf 20"

[Severity: Low]
Does this test still check that the address entry survives the subflow
destroy?

There is no userspace_pm_chk_get_addr() or dump check between
userspace_pm_rm_sf $ns2 10.0.3.2 and userspace_pm_rm_addr $ns2 20
nowait.

With "nowait", userspace_pm_rm_addr() always returns success, because
the pm_nl_ctl rem exit status is ignored.

Now suppose the kernel still deleted the entry on subflow destroy:

  rem would fail with "address with id %u not found"
  the dump above would still be ""
  chk_rm_nr 0 1 would still pass

So this test can't tell the new behaviour from the old one.

Could ID 20 be checked after rm_sf, and the pm_nl_ctl rem return value
checked too?

The "after rm_sf 20" label here, and "after rm_sf 10" in the "add &
remove address" test above, now describe the state after an explicit
rm_addr. Should these labels be updated so that failure output points at
the right step?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9%40kernel.org
