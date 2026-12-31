Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696994;
	b=soqog9K0U7tc626sfkQBs+lQ68LzfWiybZu28NB4rCIOEmEqcwhi7tSHME8w4CSSIVSm
	 qH4O/3n6CShtyS4BfFv6UxadFSC1EV2rQA/06L8qL6QZgSfmrzuZnA5fX/HZixoviBHKy
	 6a5rmI0BOWVm1VNKDfPVLGc6fpcm8YmYgO+7xQTonbFQnPxtO/2MpSRvypzfACOmFNXFL
	 wwYfXI9LRAra1IKqAS7nhEFNyQs6FT3L8SFGKRMyxtak6+JfVhjNC6eL3xBizKT8knmNb
	 4AiRbxFsALt7Sn5r8b92jj0wu1Y7NhsPUPdSSftYjQoTSgfgDRPgIMuQnSgCodJxRSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696994;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bvvJ3ENB8Qi7m1thOdjX/lEQ1D0EYJCDoUHpdxDkMuc=;
	b=qU5P/vik7H6CaooUDEIUHb9ts7tD3Hsv86Yj7QjNlTo3xiuBr24LwG4/zNQ96nyim8LK
	 s3dErbvolMmJiVEwVhqHkREhGHX83KNuv+UT+Wfh2qEylK0r9TUzqtoO/BTUdFsEg+Hd1
	 kl0f6YCl7UQE4nz17YR1XRhdardEJmnLfW5XstyFGX9c6jxuHoXad9mjn2kQIpUTK/E0V
	 tt4hEgjEgwoUL/bB/IzPP1PllB4JNMtekbEX2JZYHrAm4BOsq1EkMMCpogsfPxVku417J
	 FSlR9iJ17/NI8azscBlabUVHGMy4FlAYDfPuoa7/ne0ZjFKnMlOPEN+HtzowKUmSvdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IV+JAv0r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA195606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 06:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IV+JAv0r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613071F000DB;
	Thu, 31 Dec 2026 06:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696994;
	bh=bvvJ3ENB8Qi7m1thOdjX/lEQ1D0EYJCDoUHpdxDkMuc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IV+JAv0rQu/RvJ1mPtrTX3GwQN/Y1diP3p3xa4XGyFHi+ZcEwg8pANu8D6Cu6cjs2
	 GWNpblYeRsn2UebUYrUrlU3JrLvxG+u69BI6apUPLuSWTDEbPwqHZkxbE2lu5gPnAe
	 62pX/SKmGWkYkcGnCymzK4JdheAp2CKo7gGQq+Igd3JctpQF0Cw13JLe27YK3BAQLL
	 WqurwtQXiu904RrSDb2A4i6jK/Rlb+cCyh4Q2jDYSKT9UTRY4vCUJo9d8altr0jJQk
	 N8V5sqVbdJ2gTfbrJQfAWI5nbbT/4NXrn1bRt3ywJfT8JCPdM440ZFHEBD8AngbUtK
	 S0LTBCr0FRrZA==
Subject: Re: [PATCH mptcp-next mptcp-net v10 17/19] mptcp: pm: userspace: keep
 addr on subflow destroy
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 31 Dec 2026 06:03:13 +0000
Message-ID: <179869699395.3131.1843944677174857267@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-17-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-17-446ff86ebfbd@kernel.org>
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

Critical: 0 · High: 0 · Medium: 2 (2) · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In mptcp_pm_nl_subflow_create_doit(), pm.lock is released
  between adding a new address entry and deleting it after a connect…
- [Medium] On the server side, the new mptcp_is_fully_established() check
  does not prove that the initial ID0 entry is already in the list.
- [Low] After MPTCP_PM_CMD_SUBFLOW_DESTROY closes the last subflow of a
  local address, the entry is now kept.
- [Low] SUBFLOW_DESTROY now keeps the local address entry, so a later
  MPTCP_PM_CMD_SUBFLOW_CREATE with the same address and ID reuses it.
- [Low] At this commit, mptcp_join.sh and userspace_pm.sh still assume
  that SUBFLOW_DESTROY removes the local address entry.
- [Low] The comment "The userspace PM sent the request too early?" in
  __mptcp_subflow_connect() is stale after this patch.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  MPTCP_PM_CMD_REMOVE can report success while its RM_ADDR is dropped.
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_subflow_create_doit() increments the u8 counter…

--

mptcp: pm: userspace: keep addr on subflow destroy

With the userspace PM, MPTCP_PM_CMD_SUBFLOW_DESTROY no longer removes the
local address entry, which is now kept until MPTCP_PM_CMD_REMOVE is used.
mptcp_userspace_pm_delete_local_addr() is only called for new entries when a
subflow cannot be created, and its exception for the initial ID0 entry is
dropped. MPTCP_PM_CMD_SUBFLOW_CREATE is now rejected before adding an entry
if the connection is not fully established.

Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/403

> diff --git a/Documentation/netlink/specs/mptcp_pm.yaml b/Documentation/netlink/specs/mptcp_pm.yaml
> index 39f3facc38e55..0564c0d29843c 100644
> --- a/Documentation/netlink/specs/mptcp_pm.yaml
> +++ b/Documentation/netlink/specs/mptcp_pm.yaml
> @@ -366,7 +366,9 @@ operations:
>              - token
>      -
>        name: remove
> -      doc: Announce removal
> +      doc: >-
> +        Release a local address and its ID. The removal is only announced if
> +        this address has been announced, or is used by a subflow.

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can
MPTCP_PM_CMD_REMOVE return success while its RM_ADDR is dropped?

In net/mptcp/pm.c, mptcp_pm_remove_addr() fails when a previous RM_ADDR is
still pending, for example because no active subflow could carry it:

	if (mptcp_pm_should_rm_signal(msk)) {
		MPTCP_ADD_STATS(sock_net((struct sock *)msk),
				MPTCP_MIB_RMADDRTXDROP, rm_list->nr);
		return -EINVAL;
	}

mptcp_userspace_pm_remove_addr_entry() in net/mptcp/pm_userspace.c ignores
that return value.

At this point, mptcp_pm_nl_remove_doit() has already unlinked the local entry,
and the announcement record is gone as well. A retry would then fail with
-EINVAL because the ID is not found.

Is the notification lost in this case, with no way to send it again?

[ ... ]

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 825ea9a28353d..840881d000c9f 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -135,16 +133,10 @@ static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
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
> +	if (!is_init_id0(entry))
> +		msk->pm.local_addr_used--;
>  	sock_kfree_s(sk, entry, sizeof(*entry));

[Severity: Medium]
The TODO about the refcount is dropped here, and the commit message says:

  no need to keep an exception for the initial ID0 entry, nor to
  add a refcount for the addresses used by multiple subflows.

Can mptcp_userspace_pm_delete_local_addr() still remove an entry that another
subflow is using?

In mptcp_pm_nl_subflow_create_doit(), pm.lock is released between adding the
new entry and deleting it after a connect error. An incoming MP_JOIN takes
pm.lock, but not the msk socket lock:

CPU0
mptcp_pm_nl_subflow_create_doit()
  mptcp_userspace_pm_append_new_local_addr()
    adds (A, X), is_new = true

CPU1
subflow_token_join_request()
  mptcp_pm_get_local_id()
    mptcp_pm_userspace_get_local_id()
      finds (A, X), returns X
  subflow_req->local_id = X

CPU0
  __mptcp_subflow_connect() fails, e.g. on a bind or route error
  mptcp_userspace_pm_delete_local_addr()
    removes (A, X), as is_new is still true

After that, MPTCP_PM_CMD_REMOVE for X fails with -EINVAL, no RM_ADDR can be
sent for it, and X can be given to another address while a subflow uses it.

The notes in the patch list this race as not handled and not new. Could the
commit message be adjusted, or the entry be kept when another subflow has
started to use it?

>  	return 0;
>  }
>  
> @@ -448,6 +440,13 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  		goto create_err;
>  	}
>  
> +	/* Too early: the entry could be the one of the initial subflow */
> +	if (!mptcp_is_fully_established(sk)) {
> +		err = -ENOTCONN;
> +		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
> +		goto release_sock;
> +	}
> +

[Severity: Medium]
Is this check in mptcp_pm_nl_subflow_create_doit() enough to protect the
initial ID0 entry on the server side?

mptcp_sk_clone_init() makes the msk reachable by token, marks it as fully
established and unlocks it, all before the initial ID0 entry is added. A
create command with ID 0 in that window would pass the check:

CPU0
subflow_syn_recv_sock()
  mptcp_sk_clone_init()
    mptcp_token_accept()
    __mptcp_subflow_fully_established()
    bh_unlock_sock(nsk)

CPU1
mptcp_pm_nl_subflow_create_doit()
  mptcp_is_fully_established() is true
  mptcp_userspace_pm_append_new_local_addr()
    adds the ID0 entry, is_new = true

CPU0
  mptcp_pm_new_connection()
    mptcp_pm_userspace_add_id0()
      ID 0 is already used, nothing is added

CPU1
  __mptcp_subflow_connect() fails
  mptcp_userspace_pm_delete_local_addr()
    removes the ID0 entry

The create always fails if the server socket is not accepted yet, because
mptcp_subflow_create_socket() has:

	if (unlikely(!sk->sk_socket))
		return -EINVAL;

Before this patch, the is_init_id0() early return in
mptcp_userspace_pm_delete_local_addr() kept this entry. Now a later
MPTCP_PM_CMD_REMOVE for ID 0 would fail with -EINVAL, until a new MP_JOIN on
the initial address or an announce with ID 0 adds the entry back.

The notes in the patch mention this case as not handled, when the daemon knows
the token before the "created" event. Would it make sense to keep the
is_init_id0() exception for it, or to describe this limit in the commit
message?

[Severity: Low]
This isn't a bug, but is the comment in __mptcp_subflow_connect() in
net/mptcp/subflow.c now stale?

	/* The userspace PM sent the request too early? */
	if (!mptcp_is_fully_established(sk))
		goto err_out;

mptcp_pm_nl_subflow_create_doit() is the only userspace PM caller. It now does
the same check first, and the msk socket lock is held across both.

Could the comment be updated, for example to describe a safety net for all
callers?

>  	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
>  						       &is_new);
>  	if (err < 0) {

[Severity: Medium]
This isn't a bug introduced by this patch, but can msk->pm.extra_subflows wrap
a few lines below in mptcp_pm_nl_subflow_create_doit()?

	spin_lock_bh(&msk->pm.lock);
	msk->pm.extra_subflows++;
	spin_unlock_bh(&msk->pm.lock);

This counter is a u8, and it is incremented without checking for 255. The same
local address and ID can be reused for many subflows with different ports, so
the number of IDs does not limit them.

With 255 extra subflows on a connection, one more create command wraps the
counter to 0. If the connect fails, __mptcp_pm_close_subflow() in
net/mptcp/protocol.h then warns and skips the decrement:

	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))

If the connect succeeds, the next subflow close does the same in
mptcp_pm_subflow_check_next().

The notes in the patch say this is addressed by "mptcp: pm: userspace: cap
extra_subflows on Netlink subflow creation", which is not in this series.

> @@ -594,9 +593,6 @@ int mptcp_pm_nl_subflow_destroy_doit(struct sk_buff *skb, struct genl_info *info
>  		goto release_sock;
>  	}
>  
> -	spin_lock_bh(&msk->pm.lock);
> -	mptcp_userspace_pm_delete_local_addr(msk, &addr_l);
> -	spin_unlock_bh(&msk->pm.lock);
>  	mptcp_subflow_shutdown(sk, ssk, RCV_SHUTDOWN | SEND_SHUTDOWN);
>  	mptcp_close_ssk(sk, ssk, mptcp_subflow_ctx(ssk));

[Severity: Low]
The entry is now kept when mptcp_pm_nl_subflow_destroy_doit() closes the last
subflow of a local address, and the commit message says:

  only the backup flag can be changed, with MPTCP_PM_CMD_SET_FLAGS.

What does userspace get when it does that in this state?

mptcp_userspace_pm_set_flags() updates the entry first, then returns the
result of the subflow search:

	entry = mptcp_userspace_pm_lookup_addr(msk, &local->addr);
	if (entry) {
		if (bkup)
			entry->flags |= MPTCP_PM_ADDR_FLAG_BACKUP;
		else
			entry->flags &= ~MPTCP_PM_ADDR_FLAG_BACKUP;
	}
	spin_unlock_bh(&msk->pm.lock);

	ret = mptcp_pm_mp_prio_send_ack(msk, &local->addr, &rem, bkup);

With no matching active subflow, mptcp_pm_mp_prio_send_ack() returns -EINVAL.
The command then fails with "subflow not found", although the flag has been
changed and is not restored.

The new value is visible with GET_ADDR, and is used by
mptcp_pm_userspace_get_priority() for later MP_JOINs.

Should the command succeed when only the entry is updated, or should this
error be mentioned in the commit message and in the specs?

[Severity: Low]
What happens to the kept entry if a later create command uses the same address
and ID, but with different flags or another interface?

On a full match, mptcp_userspace_pm_append_new_local_addr() returns the ID
without comparing or updating the entry's flags and ifindex:

	} else if (addr_match && id_match) {
		ret = entry->addr.id;
	}

mptcp_pm_nl_subflow_create_doit() still uses the requested values for the new
subflow:

	local.flags = entry.flags;
	local.ifindex = entry.ifindex;

For example:

  create (A, ID 5, backup)
  destroy
  create (A, ID 5, no backup)

The new subflow is not a backup one, but the entry still has the backup flag.
Later MP_JOINs received on A then get this flag from
mptcp_pm_userspace_get_priority(), and GET_ADDR and dumps report the old
values.

The commit message says that the entry keeps its flags and interface, but not
that a create with different ones is accepted and only partly applied. Could
the entry be updated here, or userspace be told about the mismatch?

[Severity: Low]
Do mptcp_join.sh and userspace_pm.sh fail at this commit, now that
mptcp_pm_nl_subflow_destroy_doit() no longer removes the entry?

In userspace_tests() from mptcp_join.sh:

  - "userspace pm add & remove address" expects ID 10 to be gone from the
    dump after "rm_sf 10", and local_addr_used to be 0 at the end.
  - "userspace pm create destroy subflow" expects an empty dump after
    "rm_sf 20", while ID 20 is now kept.

In userspace_pm.sh, test_subflows() announces an address still bound to ID 23,
and test_subflows_v4_v6_mix() uses ID 23 with 10.0.2.2 while it is still bound
to dead:beef:2::2. Both commands are now rejected with -EINVAL.

The commit message says the selftests are adapted in the next patches, and
this is fixed later in the series by:

  selftests: mptcp: join: explicitly remove userspace pm addresses
  selftests: mptcp: userspace: clear local address entries

Is this short window of selftest failures acceptable for bisection?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd%40kernel.org
