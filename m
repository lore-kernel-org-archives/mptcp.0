Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797766746;
	b=X6qUKTT/PxtnJQWup1vm2jW2bS6DQDJDWZWEaT4O1UhNbUq9M8/F0440EB9bN5LxCq7Y
	 ZRocMq9k9k8hYz2W72Q2tnpZYmVq/h/k3BUuxC6x4/vHUwak4CCN7qq+SxP42MUsyIvkP
	 Rsyt2hFtte7bTVFyR7hvNdOljuwKSBw/OxdaQVrXwxEdV8Fx00VdwhrO4lkKI9ms44z0n
	 +0P5qz4xbP4gACu+HSZ65YqzifVGXEM+/jzElVS5wVbgsBbRSJ1i8G3Oqzdt24vXK7meK
	 bHaAO/k7Wcvp68W7Ie9cRnTkxUsxTofy//tLeeQ53b544oi6Xc5ZuBfMfFoBwdzGFQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766746;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oXLRRpXijwvLtaiH9SObfAhP0Ec2Cw0EqSOqztkhUbA=;
	b=hHRe2MqPR1ONEDkIs83zKWIWT/bqZo4YzfRD9QMAFx9rjNUntXDoTePL0BKf/rYepOzh
	 jJONaYJp+YYuEUR+/UcrzOfJs7kWwADQK1ZvQZ7SjY7AITWeGogHDkkFj7/Dtkx/SbCVj
	 RB4wdVRHJ3fdVSbQnYi2WABprrXS+9/jxF6icsgFJTi9ip1tgc+8NB81MDtBEINn3c/tm
	 IlHX5ZFX+a1i76XbUt6Zjm3LsYq/uu5gTMHjk53lGmyMQ9pasj5pNzBDJzFtle3iFjnYY
	 X2jxYOWwG5E3NhNYnxhKSsxh4dngC1qGTcfi0Rf+HlmPMpeRgZLTa4OJKghEwHxXPJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N0uDP/Z7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE25606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0uDP/Z7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 582851F008B0;
	Sun, 20 Dec 2026 11:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797766746;
	bh=oXLRRpXijwvLtaiH9SObfAhP0Ec2Cw0EqSOqztkhUbA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=N0uDP/Z7yiU1L6vI2grgESlYeAPx+9BbHqlEHSqDcLAgU0MdcVp2yNun2IXT0MbKC
	 fDtZbADOnexmO+CaiilFD3aNYtAmfnBJ3eCTVo2i7fW22tXE0vWGMkrNec3UC/hqC9
	 KX1bx1rljpwEJGhHLqiSmTuCbBViYsBKBjitE3RvQzC3JM11MZi4rUyIduVunw+f/z
	 2rOqnJGgjFfuZ9HXB8CgUB2GFxSJm3UlplUNvds84Dv52ofkqp7bB46G39KGyvVzn7
	 SeGVEIsrGhSfPdoFaEKXK0zk0L2GZlPYeLknQiQyNc0X6jMb1HCUV/kWsWk++j0cFR
	 kW87GMBQCDO/A==
Subject: Re: [PATCH mptcp-next mptcp-net v6 15/15] selftests: mptcp:
 userspace: clear local address entries
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sun, 20 Dec 2026 11:39:05 +0000
Message-ID: <179776674591.3145.1234373587951137680@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-15-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-15-97023dab5c3e@kernel.org>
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

- [Low] This patch adds seven `pm_nl_ctl rem id 23 token ...` calls to
  userspace_pm.sh (test_subflows at lines 607, 648, 688, 731, 772 and…
- [Low] The comment above mptcp_userspace_pm_delete_local_addr() in
  net/mptcp/pm_userspace.c (lines 123-125, added by the series commit…

--

selftests: mptcp: userspace: clear local address entries

The userspace PM no longer drops a local address entry when its subflow
is destroyed. This patch updates userspace_pm.sh to remove the id 23
entry explicitly after each subflow subtest. That lets the next subtests
reuse the same address with another ID.

> Now that the address entries are only removed from the local address
> list when a REMOVE_ADDR is sent by the userspace PM, they are no longer
> removed when a subflow is deleted.

[Severity: Low]

Is this description accurate? Later in this same commit message there is
"no RM_ADDR is sent", and the new test comments say "Clear the local
address entry: not announced, no RM_ADDR sent".

In mptcp_pm_nl_remove_doit() in net/mptcp/pm_userspace.c, the entry is
always unlinked and freed:

	list_del_rcu(&match->list);
	if (!is_init_id0(match))
		msk->pm.local_addr_used--;
	spin_unlock_bh(&msk->pm.lock);

	mptcp_userspace_pm_remove_addr_entry(msk, match);
	...
	kfree_rcu_mightsleep(match);

However, mptcp_userspace_pm_remove_addr_entry() returns without sending
anything if the address is not announced and no subflow uses it:

	if (mptcp_pm_announced_remove(msk, &entry->addr))
		anno_nr++;
	else if (!mptcp_pm_has_subflow_saddr(msk, &entry->addr))
		return;

So the entry stays until MPTCP_PM_CMD_REMOVE is called, whether or not a
RM_ADDR goes out.

The comment above mptcp_userspace_pm_delete_local_addr(), added in
"mptcp: pm: userspace: keep addr on subflow destroy", uses the same
wording:

/* Only for new entries, after an error: the other ones are kept until a RM_ADDR
 * is sent, even without subflows, as the address might still be available.
 */

Could the commit message and this comment both say that entries stay until
the userspace PM removes them, and that a RM_ADDR is only sent when needed?

> diff --git a/tools/testing/selftests/net/mptcp/userspace_pm.sh b/tools/testing/selftests/net/mptcp/userspace_pm.sh
> index 30a809752d1bb..8ba35f8a02f02 100755
> --- a/tools/testing/selftests/net/mptcp/userspace_pm.sh
> +++ b/tools/testing/selftests/net/mptcp/userspace_pm.sh
> @@ -603,6 +603,8 @@ test_subflows()
>  	verify_subflow_events "$server_evts" "$SUB_CLOSED" "$server4_token" "$AF_INET" "10.0.2.1"\
>  			      "10.0.2.2" "$client4_port" "23" "$client_addr_id" "ns1" "ns2"
>  
> +	# Clear the local address entry: not announced, no RM_ADDR sent
> +	ip netns exec "$ns1" ./pm_nl_ctl rem id 23 token "$server4_token"

[Severity: Low]

What happens with this removal on kernels that don't have "mptcp: pm:
userspace: keep addr on subflow destroy"?

On those kernels, mptcp_pm_nl_subflow_destroy_doit() still calls
mptcp_userspace_pm_delete_local_addr(). The id 23 entry is already gone at
this point, so mptcp_pm_nl_remove_doit() takes the !match path:

	match = mptcp_userspace_pm_lookup_addr_by_id(msk, id_val);
	if (!match) {
		spin_unlock_bh(&msk->pm.lock);
		release_sock(sk);
		goto out;
	}

The kernel then returns -EINVAL with the extack "address with id 23 not
found". pm_nl_ctl prints the netlink error and the extack to stderr. It
then exits with status 1 from do_nl_req():

	if (err)
		error(1, 0, "bailing out due to netlink error[s]");

userspace_pm.sh never checks this exit status. There are seven new calls,
six in test_subflows() and one in test_subflows_v4_v6_mix(). On stable
kernels each one would add an error block to the log without changing the
test result.

The reverse case goes unnoticed too. If DESTROY_SUBFLOW started dropping
the entry again on a new kernel, this rem would fail and the test would
still pass.

The companion mptcp_join.sh patch handles both cases with
userspace_pm_has_addr():

	[ -n "$(userspace_pm_get_addr $1 $2 2>/dev/null)" ] ||
		mptcp_lib_fail_if_expected_feature "addr kept after rm_sf"

It also only removes the address if the entry is still there. Would a
similar check make sense here?

>  	# RM_ADDR from client to server machine
>  	ip netns exec "$ns2" ./pm_nl_ctl rem id $client_addr_id token\
>  	   "$client4_token"

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e%40kernel.org
