Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555449;
	b=R82cyvidbVu4VT3lKMjH6RVUPEjDsQo2OxSelSHYgmHtocO/OwVzdO4UNWvSHH4TxaSZ
	 IaMs/qnhvLHK9PBrtKx6HfVG1vof18K2NJkvEc9xMGS/f4T+DnY1WkwNdzrVnOGQAXV5k
	 BQoPAtQJ5ba9biJJomEIUTlmMrWwaKfsaTQzXMjoYf+TvAWRi7je1oaaMIMvJRGW7ACVU
	 Wc7oV/9NLbs0No4eIezYjOx12+tK1ZafwqUQ6YriIJ7WOiwa1fjifuHupGFz/43YZR1+F
	 znHocVD616FX0NQd6EgcqSfUc6qnkOUqGhpP/p5+BCf3v+e2UZUV/4K6ANj8GLPTf4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555449;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RAr4RUVHPVorYof7/aHno/BGdybUWyGCyQ/5flnWsjE=;
	b=XsADfkLVmvr9SX6eseIknVY3vognJjwOKLVcH7+GBxoPVnHdDgXFlCgQ0YCw6We6+aph
	 Zy3tHZU1+v7Q9yMLJjfzZ28kEyBx6EfD7KzE7yhP9aOArhdRwCc5Gb94inO47K0ZpyZxy
	 qbN1zd05Iez4fOsbAuEATyP4UCX5zeCSGYbK8+sDmXf1K3c685HYJllWkGSFWxDZY83yV
	 DH3bUj5BoiUCjfXp1jQJEMvcqC3K8BT8/g8lH9j/+NTI+soGhYCc0VKvDXHuh73bLNiu0
	 59mBlsfaDexOoqY4tWgMm3S+qWY2/NOIzOlUNZ1Sa1sVlUQHA1jDJf+tW+7qdXMsgrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqzr66Xh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EA5606A31D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 00:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqzr66Xh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9756B1F000D9;
	Fri, 18 Dec 2026 00:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555448;
	bh=RAr4RUVHPVorYof7/aHno/BGdybUWyGCyQ/5flnWsjE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jqzr66XhMaGyYkyyoUsa49yVvGnIJlRBpSoVMcjoy0VH8ome3RsnNB/AKF4fcC/yX
	 H7Fiv7sZgrphtTHj55u73hPwx1dwUyhu/Urs9DVQzDak3lC9u6H/vUfX5kFKtb0fwh
	 VFqOhXzq0waPR0nWc44T/a6BOQ6rtiPbLtdeQJNWidXgxmeL7zuhg9HbcbJy3/E7W0
	 W4XEK1kuMltlS7/EnRi5oa0ZNLam150llK0YRteJ5Xtu5hfP2d2zuN16jaxND4C8QA
	 udM+TupJYZo0Zx1qw2lqgCnyGPwTKU7ZEYvtyMYnIkgmvJMo2ziWumSWetynYWVZH0
	 I5ywWA6uur3fw==
Subject: Re: [PATCH mptcp-next mptcp-net v5 08/12] selftests: mptcp: join: fix
 userspace_pm_rm_addr helper
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 18 Dec 2026 00:57:28 +0000
Message-ID: <179755544817.3145.12268269759212057650@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-8-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-8-df1a58dd66f9@kernel.org>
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

- [Low] selftests: mptcp: race after peer RmAddr wait in
  userspace_pm_rm_addr()

--

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> @@ -3870,15 +3870,19 @@ userspace_pm_add_addr()
>  userspace_pm_rm_addr()
>  {
>  	local evts=$evts_ns1
> +	local peer=$ns2
>  	local tk
>  	local cnt
>  
> -	[ "$1" == "$ns2" ] && evts=$evts_ns2
> +	if [ "$1" == "$ns2" ]; then
> +		evts=$evts_ns2
> +		peer=$ns1
> +	fi
>  	tk=$(mptcp_lib_evts_get_info token "$evts")
>  
> -	cnt=$(rm_addr_count ${1})
> +	cnt=$(rm_addr_count ${peer})
>  	ip netns exec $1 ./pm_nl_ctl rem token $tk id $2
> -	wait_rm_addr $1 "${cnt}"
> +	wait_rm_addr ${peer} "${cnt}"
>  }
>  
>  # $1: ns ; $2: addr ; $3: id
>

[Severity: Low]
Checking the counter on the peer is the right fix. A side effect is
that this helper now returns as soon as MPTcpExtRmAddr is bumped on
the peer. Before, the wait always timed out, which added about one
second of delay after every RM_ADDR. Did anything rely on that delay?

On the peer, mptcp_pm_rm_addr_or_subflow() increments
MPTCP_MIB_RMADDR right after mptcp_close_ssk(). At that point the FIN
has only been queued towards the sender. The sender then tears the
subflow down asynchronously: subflow_sched_work_if_closed() schedules
mptcp_worker, and msk->pm.extra_subflows is only decremented later in
mptcp_pm_subflow_check_next(). For the ID 0 case,
__mptcp_has_initial_subflow() keeps counting the initial subflow in
mptcp_diag_fill_info() until msk->first leaves TCP_ESTABLISHED.

Both callers in userspace_tests() run chk_mptcp_info and
chk_subflows_total right after userspace_pm_rm_addr(). These are
"userspace pm add & remove address" and "userspace pm send RM_ADDR
for ID 0". Both checks are single-shot ss reads on the two
namespaces. Could they now see stale values on the sender side, such
as subflows=1 or subflows_total=2, on a loaded or debug kernel?

Should this helper also wait for the sender side to finish, either
for the SUB_CLOSED event or for the subflow count to drop? The
alternative would be to make those checks poll. This is only a
possible source of flaky selftest runs, not a kernel issue.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9%40kernel.org
