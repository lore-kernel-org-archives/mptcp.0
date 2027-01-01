Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802256;
	b=ZpGCXCuwn4KE4RfSlOL9IYDzP90Nwj7OhzNqV2jG9cHXFTmRxYAJGeRzM/rVHjTKhyoY
	 Ljn75qDJGJd/wH9ifrVLxAP40exVB6umnZE5C6aBpo0jH5VrPyJSdkKzp2nPUoB5c7ebz
	 gFgTfkX1q8GLzwIMjvhtc7oX/NSW36dyv0nVWAIqPvYM9AnsAuA5Oe4lREjRacCv96AgS
	 By89m6OSJybmXV7VkffA6H8Be7aJmi15xUo5CNOFe56DyVhNMeAMyGYsQ+adPexZFTpPt
	 z+Y1PPrkcLSIT/gsOSC0ooft5LLImsa93mdyesho2sG5p3UlvmI1GiZFIFYum6B/nSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802256;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S8G7mQcEInd9OOBNT07GqlwHr56JQ2YfhvXB+m1dNGI=;
	b=BAA+KqyDfhrX/IR4smhcGn2TMelC4tgIQmCqjveMkPAHcpBbFKl/8WnTXrYKkxTVNCKu
	 pp5oaVAZLmv+Fcpap7ovMYPlNpoFBuDoIXRoFCYTQNkYD7c3ZylKul2girkBEfErvvHI5
	 PJgmYo3VvaB59ZtItQ1xtSW7Gj2kpMOTKL8JuFMFFn8X8fknyPyaOtIiTpxndSinOpsYm
	 aR7rIGjXvva1FQtxlY5Y5yRU291wRbuFKTJTELowO0KzjI1mUdyMfRBqNTdgZerQWWzNu
	 75E2+aisCrkOHnY6glED8fr6Zge2C8ea/SMjyfUCtJnenbsk0e1IBbrArRkdpw2cQ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lk+yDdBj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED253606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lk+yDdBj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9973E1F000C4;
	Fri,  1 Jan 2027 11:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802255;
	bh=S8G7mQcEInd9OOBNT07GqlwHr56JQ2YfhvXB+m1dNGI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lk+yDdBje1UtyrzU3AtVjUwVbr8O55WSCC4bKZ30eBozMszgcYEvLnAmD8L2qkAeE
	 i+gff6G4FllIQrmaVRYBKN1RW7EfEqvy1B1qUrRZ97CvfRqLaAlyChtwmxvhaPR8hH
	 Q+naWtgtVWL3JC7nvg8U6a1mR99z/+uJ3MROpkQNQa+3rbxX7IOcEyav1LcnCHLveu
	 AytqUoKgRhxm306oqTPDKgG8k0piVJfBDwgbc5uNJqx8Zh1ubd9YRlizh3XmdeY+wI
	 gmCTTCtc4jzMPhItSckZxKt6FZ1lLmjcMqjcy1AJdohZOFF0Mab7aRUtUVdieOF+w9
	 pVsTqceI9pmKw==
Subject: Re: [PATCH mptcp-next mptcp-net v11 19/21] mptcp: pm: userspace: keep
 addr on subflow destroy
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:35 +0000
Message-ID: <179880225521.3131.16574135820820543194@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-19-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-19-22f201fcdea3@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 (1) · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On the server side, the new mptcp_is_fully_established() check
  in mptcp_pm_nl_subflow_create_doit() does not guarantee that the…
- [Medium] At this commit, the MPTCP selftests still expect
  SUBFLOW_DESTROY to release the local address entry.
- [Medium] The error path of mptcp_pm_nl_subflow_create_doit() can delete
  an address entry that an incoming MP_JOIN has started to use.
- [Low] After MPTCP_PM_CMD_SUBFLOW_DESTROY, the address entry now stays
  in userspace_pm_local_addr_list.
- [Low] The patch fixes a user-visible failure: after
  MPTCP_PM_CMD_SUBFLOW_DESTROY, MPTCP_PM_CMD_REMOVE returned -EINVAL and…
- [Low] The new early check in mptcp_pm_nl_subflow_create_doit() returns
  -ENOTCONN and sets the extack text "connect error: -107".

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  MPTCP_PM_CMD_REMOVE can return success and drop the address entry…
- [Low] This problem wasn't introduced by this patch, but when
  MPTCP_PM_CMD_SUBFLOW_CREATE uses a wildcard local address with a non-…

--

mptcp: pm: userspace: keep addr on subflow destroy

With the userspace PM, MPTCP_PM_CMD_SUBFLOW_DESTROY no longer removes the
local address entry, which is now kept until MPTCP_PM_CMD_REMOVE is used.
The helper deleting entries is only called after a failed subflow creation,
without the exception for the initial ID0 entry. New subflows are refused
earlier if the connection is not fully established, and the Netlink specs are
updated.

> This is a change of behaviour: after MPTCP_PM_CMD_SUBFLOW_DESTROY, the
> address ID is still linked to the same address and local port. The

[ ... ]

> other peer. The entry is still counted in mptcpi_local_addr_used, except
> with the ID 0, and it keeps its flags and interface: only the backup
> flag can be changed, with MPTCP_PM_CMD_SET_FLAGS. The Netlink specs are
> updated.

[Severity: Low]
Will MPTCP_PM_CMD_SET_FLAGS report an error here even though the flag has been
changed?

mptcp_userspace_pm_set_flags() updates the entry first, then returns the
result of mptcp_pm_mp_prio_send_ack():

net/mptcp/pm_userspace.c:mptcp_userspace_pm_set_flags() {
    ...
		if (bkup)
			entry->flags |= MPTCP_PM_ADDR_FLAG_BACKUP;
    ...
	ret = mptcp_pm_mp_prio_send_ack(msk, &local->addr, &rem, bkup);
    ...
	if (ret < 0)
		GENL_SET_ERR_MSG(info, "subflow not found");

mptcp_pm_mp_prio_send_ack() in net/mptcp/pm.c returns -EINVAL when no active
subflow matches the local and remote addresses.

If the destroyed subflow was the only match, the kept entry is modified, but
the daemon gets -EINVAL with "subflow not found". Before this patch, the entry
was gone after a local destroy, so the same sequence failed without any side
effect.

Should the commit message mention this error, or should the command succeed
when only the entry matches?

> Note that the selftests expecting the previous behaviour are adapted in
> the next patches.

[Severity: Medium]
Do the MPTCP selftests fail between this commit and the ones adapting them,
when bisecting or testing each commit separately?

In mptcp_join.sh, userspace_tests() still expects the entries to be released
by the subflow destroy, in the "userspace pm add & remove address" and
"userspace pm create destroy subflow" subtests. The dumps and counters checked
after "rm_sf 10" and "rm_sf 20" no longer match.

In userspace_pm.sh, test_subflows() and test_subflows_v4_v6_mix() reuse ID 23
or its address without removing the entry first, which is now rejected with
-EINVAL.

This is resolved later in the series, by these two commits:

  selftests: mptcp: join: explicitly remove userspace pm addresses
  selftests: mptcp: userspace: clear local address entries

> Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/403

[Severity: Low]
This isn't a bug, but could the commit message say that the missing Fixes: tag
is deliberate?

The patch addresses a user-visible failure: MPTCP_PM_CMD_REMOVE returning
-EINVAL after MPTCP_PM_CMD_SUBFLOW_DESTROY, with no RM_ADDR sent. The deletion
causing it is dropped from mptcp_pm_nl_subflow_destroy_doit() in
net/mptcp/pm_userspace.c.

The reason for not having the tag, "better not to backport a change of
behaviour", is only given in the v7 changelog below the '---' line, which is
dropped when the patch is applied.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 23f99046f5aae..399c67ddeafc9 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -151,16 +149,10 @@ static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
>  	if (!entry)
>  		return -EINVAL;
>  
> -	/* Linked to the initial subflow: only removed with RM_ADDR */
> -	if (is_init_id0(entry))
> -		return 0;
> -
> -	/* TODO: a refcount is needed because the entry can
> -	 * be used multiple times (e.g. fullmesh mode).
> -	 */
>  	list_del_rcu(&entry->list);

[Severity: Medium]
Can this now delete an ID0 entry that an incoming MP_JOIN has started to use?

mptcp_pm_nl_subflow_create_doit() publishes the new entry under pm.lock, then
releases this lock during __mptcp_subflow_connect(). The error path only looks
at is_new before calling mptcp_userspace_pm_delete_local_addr().

If the ID0 entry is absent, e.g. after a MPTCP_PM_CMD_REMOVE for ID 0:

CPU0
mptcp_pm_nl_subflow_create_doit()
   mptcp_userspace_pm_append_new_local_addr()
      ID0 entry added, is_new = true

CPU1
subflow_token_join_request()
   mptcp_pm_get_local_id()
      returns ID 0 from this entry, without the msk socket lock

CPU0
   __mptcp_subflow_connect() fails
   mptcp_userspace_pm_delete_local_addr()
      list_del_rcu(&entry->list);

The MP_JOIN can still complete, with mptcp_finish_join() using msk->join_list
when the msk is owned by the command. Its subflow would then use an ID without
an entry, and MPTCP_PM_CMD_REMOVE for this ID would fail with -EINVAL.

The race already existed for the non-zero IDs, but the is_init_id0() early
return was preventing it for ID 0.

The TODO is also dropped, with the commit message saying there is no need to
"add a refcount for the addresses used by multiple subflows". Is that still
correct with this race?

> +	if (!is_init_id0(entry))
> +		msk->pm.local_addr_used--;
>  	sock_kfree_s(sk, entry, sizeof(*entry));
> -	msk->pm.local_addr_used--;
>  	return 0;
>  }
>  
> @@ -443,6 +435,13 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  		goto create_err;
>  	}
>  
> +	/* Too early: the entry could be the one of the initial subflow */
> +	if (!mptcp_is_fully_established(sk)) {

[Severity: Medium]
Is this check enough on the server side to guarantee that the initial ID0
entry has already been added?

mptcp_sk_clone_init() in net/mptcp/protocol.c publishes the token, marks the
msk as fully established, then unlocks it. The ID0 entry is only added later,
from subflow_syn_recv_sock():

CPU0
subflow_syn_recv_sock()
   mptcp_sk_clone_init()
      mptcp_token_accept()
      __mptcp_subflow_fully_established()
      bh_unlock_sock(nsk)

CPU1
mptcp_pm_nl_subflow_create_doit(), with ID 0
   mptcp_is_fully_established() is true
   mptcp_userspace_pm_append_new_local_addr()
      ID0 entry added, is_new = true

CPU0
   mptcp_pm_new_connection()
      mptcp_pm_userspace_add_id0()
         an entry already exists, nothing is added

CPU1
   __mptcp_subflow_connect()
      mptcp_subflow_create_socket()
         -EINVAL: sk->sk_socket is NULL, the msk is not accepted yet
   mptcp_userspace_pm_delete_local_addr()
      the ID0 entry is removed

The initial subflow is then left without its entry. MPTCP_PM_CMD_REMOVE for
ID 0 fails with -EINVAL, and no RM_ADDR can be sent. Before this patch, the
is_init_id0() early return in mptcp_userspace_pm_delete_local_addr() was
preventing this deletion.

This needs a daemon knowing the token before the "created" event. The notes
below the '---' line mention this case, but the commit message does not. Could
it be handled, or at least described in the commit message?

> +		err = -ENOTCONN;
> +		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);

[Severity: Low]
Is this extack message useful in mptcp_pm_nl_subflow_create_doit()? When
mptcp_is_fully_established() is false, "connect error: -107" only repeats the
returned errno, and no connect has been attempted at this point.

The string matches what was printed before, when __mptcp_subflow_connect()
returned -ENOTCONN for the same condition. Could it be dropped, or replaced by
something like "connection not fully established"?

> +		goto release_sock;
> +	}
> +
>  	spin_lock_bh(&msk->pm.lock);
>  	if (msk->pm.extra_subflows >= MPTCP_PM_MAX_EXTRA_SUBFLOWS) {
>  		spin_unlock_bh(&msk->pm.lock);

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but can the error
path further down in mptcp_pm_nl_subflow_create_doit() leave an implicit
address entry behind?

When the subflow is created from a wildcard local address with a non-zero ID,
the connect path can add a second entry for the routed source address:

subflow_chk_local_id()
   mptcp_pm_get_local_id()
      mptcp_pm_userspace_get_local_id()
         mptcp_userspace_pm_append_new_local_addr(msk, skc, true, NULL)

is_new is NULL there, so the caller doesn't know about this new entry. If
tcp_connect() then fails, e.g. with -ENOBUFS or -ECONNREFUSED, only the
wildcard entry is removed:

		if (is_new) {
			spin_lock_bh(&msk->pm.lock);
			mptcp_userspace_pm_delete_local_addr(msk, &entry);
			spin_unlock_bh(&msk->pm.lock);
		}

The implicit entry stays in the list with an ID picked by the kernel, and is
still counted in local_addr_used.

> @@ -596,9 +595,6 @@ int mptcp_pm_nl_subflow_destroy_doit(struct sk_buff *skb, struct genl_info *info
>  		goto release_sock;
>  	}
>  
> -	spin_lock_bh(&msk->pm.lock);
> -	mptcp_userspace_pm_delete_local_addr(msk, &addr_l);
> -	spin_unlock_bh(&msk->pm.lock);
>  	mptcp_subflow_shutdown(sk, ssk, RCV_SHUTDOWN | SEND_SHUTDOWN);

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can
MPTCP_PM_CMD_REMOVE return success after a destroy while its RM_ADDR is never
queued?

mptcp_userspace_pm_remove_addr_entry() in net/mptcp/pm_userspace.c ignores the
return value of mptcp_pm_remove_addr(), which fails if a previous RM_ADDR is
still pending:

net/mptcp/pm.c:mptcp_pm_remove_addr() {
    ...
	if (mptcp_pm_should_rm_signal(msk)) {
		MPTCP_ADD_STATS(sock_net((struct sock *)msk),
				MPTCP_MIB_RMADDRTXDROP, rm_list->nr);
		return -EINVAL;
	}

For example, with two announced addresses and all the subflows destroyed, the
first removal stays pending: mptcp_pm_addr_send_ack_avoid_list() has no active
subflow to send it on. The second removal is then dropped, but the command
still returns 0.

mptcp_pm_nl_remove_doit() has already unlinked the entry at that point, so the
removal cannot be tried again.

An earlier commit in this series, "mptcp: pm: userspace: no ID0 exception for
RM_ADDR", documents this limitation.

>  	mptcp_close_ssk(sk, ssk, mptcp_subflow_ctx(ssk));
>  	MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_RMSUBFLOW);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
