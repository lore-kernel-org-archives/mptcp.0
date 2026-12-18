Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555448;
	b=en+l2IS8SOzT6wFAW9PQuDnW36gRZxKADmXYgxehGL6mU0coMvdKuhDF2YN9BO5ojKd1
	 Re0HLD7VDlq6nhQPTmLzDiSydTo55dj1wzNwcGJk7RWh5JKH2yt46JNXhMxGLOLwrZNm3
	 v8iABu+qoWHXwquqsuiKYmE5pav/tJBEQRDKQ/Bf2XVLKXI/sF4WBet5crA864gHHne2v
	 nNIDqUU5fnhNnkx4ciOiP6D03aOaIGnaFQz+9NjokYO2QobV3gSkwwjkzg6+k146ouZ2Y
	 yWA8ejQAO6xfqBfBZA7rSzpf2YBKgbqlpG71frKF+wZsBj3Gf2J4y7tEjvPVmhkgKVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555448;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=I8NQXfhz0DZCisi6RAakm7pjMEayj8mXrXK459Vc93A=;
	b=OYvpNUYeLcuJEjvNufaBKgVOp+70hpGuUGVKSjIIG9RqnpWJoS663LOi4TENMAfIFS+B
	 RprfYpz8crZm4UkKgWU47WOE4U+mytgEQOhFWFBgA/54JGzcdp/IXLGzo7DDOgQePZYl3
	 OZnlcqDzeyJuf4jgbFSNMSYPjiq/DS8Gp5XVQGHyWdHmGoFnjD0z1DmBe8xsANYEF7hQ5
	 xZf3FibZb9Tzb9yeriVSWkKtiNJUBwinGVEkYonfF1k6i1ue0hTAnyTh1ioiZMXm4ri8v
	 A20pLNjLGHJHY7Di8Bq8QhwUsLiLE0nh/sOU+zbr+HJadyF+WG0HbBVPXjx7AyFFIIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dltyAlLk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8D8606A31D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 00:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dltyAlLk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C55B71F000D9;
	Fri, 18 Dec 2026 00:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555448;
	bh=I8NQXfhz0DZCisi6RAakm7pjMEayj8mXrXK459Vc93A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dltyAlLk/APNQMog5l5bUfgScNqCFiybI4YiKyVbuiXJ5VzhCCpM0x3K2aucRwcI7
	 rBLcpuK4aHHxXrhxHWy+LBLOBHymXeD7VT21uEVZxvH55/hHCK0B1Qgw2Nf4KaffO5
	 /0Mr7eGFdppfp/zqm0qkppu+gZsIuBJWY0dudpzx2RIk9Sdct5zx1phCF7ujDNIzak
	 SufMSlO1R6EnU2n6pnKTiZavP5ZKGjPReCNn81Px1KSS67a0pnT49BZhiTaq+IWS6i
	 61CN5rXBXJoR4FBDMOMoohS/KrbedsbONann4s7o1QHOdJY6MoQPcs7S+/1hQNz7KN
	 1Wply12nXlrOQ==
Subject: Re: [PATCH mptcp-net v5 07/12] mptcp: pm: userspace: allow announcing
 ID0 addr
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 18 Dec 2026 00:57:27 +0000
Message-ID: <179755544737.3145.9418983082656833330@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-7-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-7-df1a58dd66f9@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Removing the `addr_val.addr.id == 0` rejection in
  mptcp_pm_nl_announce_doit() (net/mptcp/pm_userspace.c) makes the…

--

mptcp: pm: userspace: allow announcing ID0 addr

This patch drops the check in mptcp_pm_nl_announce_doit() that rejected an
announce with address ID 0. It relies on the initial ID0 entry, which an
earlier patch in the series adds to the userspace PM local address list.
A mismatched ID0 announce is then expected to fail in
mptcp_userspace_pm_append_new_local_addr().

Link: https://datatracker.ietf.org/doc/html/rfc8684#section-3.4.1-13 [1]

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index caaba143f8e40..1e20d3b1faab7 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -241,12 +241,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  	if (err < 0)
>  		goto announce_err;
>  
> -	if (addr_val.addr.id == 0) {
> -		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr id");
> -		err = -EINVAL;
> -		goto announce_err;
> -	}
> -

[Severity: Medium]
With this check removed, an ID0 announce for a non-initial address is now
stopped only by the ID0 entry that mptcp_pm_userspace_created() adds to
msk->pm.userspace_pm_local_addr_list. What happens when that entry is not
in the list yet?

That can happen in two ways.

First, the allocation in mptcp_pm_userspace_created() can fail. When it
does, the function returns without reporting anything:

net/mptcp/pm_userspace.c:mptcp_pm_userspace_created() {
	entry = sock_kmalloc((struct sock *)msk, sizeof(*entry), GFP_ATOMIC);
	/* Fine not to handle the ID0 case in memory pressure */
	if (!entry)
		return;
    ...
}

Second, MPTCP_PM_CMD_ANNOUNCE can arrive before mptcp_pm_new_connection()
has called mptcp_pm_userspace_created(). On the client side,
mptcp_token_get_sock() can resolve the token from connect() until
mptcp_finish_connect() handles the SYN-ACK. It does not check the
connection state, and the command only needs GENL_UNS_ADMIN_PERM.

In both cases, mptcp_userspace_pm_append_new_local_addr() is called with
needs_id == false and finds no entry with id 0. It then takes this path:

net/mptcp/pm_userspace.c:mptcp_userspace_pm_append_new_local_addr() {
    ...
	if (!addr_match && !id_match) {
		...
		} else {
			id = entry->addr.id;
		}
		...
		e = sock_kmemdup(sk, entry, sizeof(*entry), GFP_ATOMIC);
    ...
}

This creates a new ID0 entry for whatever address was passed in, and
returns 0. mptcp_pm_nl_announce_doit() then calls
mptcp_pm_announced_alloc() and mptcp_pm_announce_addr(). That queues
ADD_ADDR(B, id 0) while the initial subflow is still using a different
address A as local ID 0.

In the second case, mptcp_pm_userspace_created() later adds another ID0
entry for A without checking whether one already exists:

	spin_lock_bh(&msk->pm.lock);
	list_add_tail_rcu(&entry->list, &msk->pm.userspace_pm_local_addr_list);

Both entries have port 0, so is_init_id0() hides both of them from dumps.

A later REMOVE with loc_id 0 finds only the first entry (B) through
mptcp_userspace_pm_lookup_addr_by_id(). It sends RM_ADDR id 0, which the
peer also applies to the initial subflow, and the second ID0 entry stays
in the list.

Before this patch, ANNOUNCE always rejected id 0, so this state could not
be reached that way. At the end of the series, mptcp_pm_userspace_created()
still has no duplicate check, and the announce path has no other ID0
guard.

The commit message says:

  "if the ID is set to 0, but the address doesn't match with the existing
  one, an error will be returned by
  mptcp_userspace_pm_append_new_local_addr()"

That only holds when the ID0 entry exists. The notes below the "---" line
list these cases as not handled, but those notes will not end up in git
history.

Could an ID0 guard be kept here for when no ID0 entry is present? If not,
could this limitation be mentioned in the commit message itself?

>  	if (!(addr_val.flags & MPTCP_PM_ADDR_FLAG_SIGNAL)) {
>  		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr flags");
>  		err = -EINVAL;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9%40kernel.org
