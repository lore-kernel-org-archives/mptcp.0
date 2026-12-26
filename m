Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249032;
	b=F+K1smMGjlbrkqCu3aUna7M0mQyR9Zsk+jKT2wwSGTbwMfwRfffEpulVGBZbQtbh7369
	 2KLZOBmnQUnOuPXVhGze6c87lP8sQrXxJe+EDz1BTQYfSd0yb7KPRoMN2BNLB44D14isg
	 z2O6wq/lVYDUgjq0FKfgto2O2BD0cBsyTlAaz8cn2zm15u2DZGai3WxeyqdKPZS5vfOuU
	 mMnvCFoDpUcSaHTHG+97xhlyHXn7SAPQzLorjR1gl5/cTk/c4Ij62b3VBR3zc5/UV+Qig
	 VF1cbWodlO8hY4QUTPVbuIJ8JD/cAC8S7a6Idpjgv/GlmKTF96p2yirwOLFRiqx5NOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249032;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lg4PiChcFER5UcyPNn4x8sCNPrGUAkbPmYRACmiVMZM=;
	b=lLyKU6LqZpMsndHebZGU1YlhsCpEpZAXMoDYjIHx9Otl5qLu4e0lIvshjhhErYWJcea6
	 o/jKlYT5JNdrmx2paCsx/NPp/myKVzqycQdC92m6XG+AXFhbnmvWDNUAHFSbFpIbs4+Fm
	 b/g21yko4rlmqjcFun3qHLt7ZgJ9BlqVdUTPykGitJPa0UhQJjdDwZ2qxk7vsBTvkNhIm
	 O1A5qwNz9nVL4dmmbGmg5quBBWLzwypjf1r34h7y1N7PPeGgGnKYFFwntzkzywq50mht2
	 4J6x71VKTgLwOxMOKq+vMxVJic2w6xDkFIgSjU8qbq6HnDJ9wIuUSQaI5thuowbKfRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcWN9etl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF54606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcWN9etl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116021F000DE;
	Sat, 26 Dec 2026 01:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249032;
	bh=lg4PiChcFER5UcyPNn4x8sCNPrGUAkbPmYRACmiVMZM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LcWN9etlEEvMRK3O1IaHkMdAUKNelEAJADEUGsz3kc8rw0xydyVbpLmekHRA8wQRL
	 E82phMx6SROMGx6YwRzF/5VxC1MlCyjNgJXopw6R1EcMp+/yk5gWzF/mbQv93RNLrT
	 1VmeNVzh6VORAYB3rrUsZznqGjJK73IkOct8SX9IbAlIKpTirQHptevH3pNaIF64hZ
	 /uHjoAGIzWnx1JxOyhfVx3mO24DHndEQ6DIIihRp1KUbVA2A4IA3E/zcdBZZZgBKwM
	 7vTeA7auL0ZEMfa8U1cqJWFXYJdHpJmgv79aFcI29jNHuRFi5E76EmEzlefC2GDx+Y
	 IUqMM+u7aQrDw==
Subject: Re: [PATCH mptcp-next mptcp-net v9 17/19] mptcp: pm: userspace: keep
 addr on subflow destroy
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 01:37:11 +0000
Message-ID: <179824903159.3131.7443096523909231225@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-17-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-17-b2d3d2611e5b@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On the passive (server) side, the new
  mptcp_is_fully_established() check in…
- [Medium] At this commit, mptcp_join.sh still expects
  MPTCP_PM_CMD_SUBFLOW_DESTROY to remove the local address entry, while…
- [Medium] At this commit, userspace_pm.sh reuses the same addresses and
  the hard-coded local ID 23 after destroying subflows, without removing…
- [Medium] In mptcp_pm_nl_subflow_create_doit(), pm.lock is released
  between adding the new address entry and removing it after a connect…

--

mptcp: pm: userspace: keep addr on subflow destroy

With the userspace PM, destroying a subflow no longer removes its address
entry from the local address list: entries are now kept until the daemon uses
MPTCP_PM_CMD_REMOVE. The delete helper is only used to roll back new entries
when a subflow cannot be created, and MPTCP_PM_CMD_SUBFLOW_CREATE now requires
a fully established connection before adding an entry. The Netlink specs are
updated to describe the new behaviour.

Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/403

[ ... ]

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index b54593d0f1935..ce10750c8aff0 100644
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
Can the rollback in mptcp_pm_nl_subflow_create_doit() still remove an entry
that another subflow has started to use?

The commit message says there is no need "to add a refcount for the addresses
used by multiple subflows", but pm.lock is released between adding the entry
and removing it after a connect error. An incoming MP_JOIN to the same address
does not take the msk socket lock, so this looks possible:

process context
mptcp_pm_nl_subflow_create_doit()
  mptcp_userspace_pm_append_new_local_addr()
    adds {addr X, ID N}, is_new = true, releases pm.lock
  __mptcp_subflow_connect()

    softirq, MP_JOIN SYN to X
    subflow_token_join_request()
      mptcp_pm_get_local_id()
        mptcp_pm_userspace_get_local_id()
          finds the new entry, returns ID N
      N is saved in subflow_req->local_id

  __mptcp_subflow_connect() fails
  mptcp_userspace_pm_delete_local_addr()
    removes {addr X, ID N}

subflow_ulp_clone() in net/mptcp/subflow.c then copies the saved ID to the
child without a new lookup:

	subflow_set_local_id(new_ctx, subflow_req->local_id);

Would the incoming subflow then be using ID N while N is no longer in the
local address list? In that case, MPTCP_PM_CMD_REMOVE for N would fail with
-EINVAL, no RM_ADDR could be sent, and N could be given to another address
while still in use.

The add-then-rollback sequence was already there for non-zero IDs, but this
patch drops both the refcount TODO and the exception for the ID0 entry.

> -	msk->pm.local_addr_used--;
>  	return 0;
>  }
>  
> @@ -449,6 +441,13 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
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
Is this check in mptcp_pm_nl_subflow_create_doit() enough on the passive side?

mptcp_sk_clone_init() in net/mptcp/protocol.c publishes the token, sets
fully_established and releases the msk socket lock before the initial ID0
entry is added:

	if (!mptcp_token_accept(subflow_req, msk)) {
	...
	if (mp_opt->suboptions & OPTION_MPTCP_MPC_ACK)
		__mptcp_subflow_fully_established(msk, subflow, mp_opt);
	bh_unlock_sock(nsk);

The ID0 entry is only added later, under pm.lock but without the msk socket
lock:

subflow_syn_recv_sock()
  mptcp_pm_new_connection()
    mptcp_pm_userspace_add_id0()

If a MPTCP_PM_CMD_SUBFLOW_CREATE with local ID 0 and the initial address gets
the socket lock in between, can it pass this check and add the ID0 entry first,
with is_new = true?

mptcp_pm_userspace_add_id0() would then find a matching entry and add nothing,
leaving the initial subflow relying on the entry from the command.

A connect error is the expected result at this point, because
mptcp_subflow_create_socket() fails while the server socket has not been
accepted:

	if (unlikely(!sk->sk_socket))
		return -EINVAL;

The rollback would then remove the ID0 entry, and a later MPTCP_PM_CMD_REMOVE
for ID 0 would fail with -EINVAL without sending a RM_ADDR. Before this patch,
the is_init_id0() early return in mptcp_userspace_pm_delete_local_addr()
prevented this removal.

The notes below the --- line mention that an ID0 entry could still be added
before the initial one on the server side, if the daemon knows the token before
the "created" event. They don't mention that this entry can now be removed
after the error.

>  	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
>  						       &is_new);
>  	if (err < 0) {
> @@ -595,9 +594,6 @@ int mptcp_pm_nl_subflow_destroy_doit(struct sk_buff *skb, struct genl_info *info
>  		goto release_sock;
>  	}
>  
> -	spin_lock_bh(&msk->pm.lock);
> -	mptcp_userspace_pm_delete_local_addr(msk, &addr_l);
> -	spin_unlock_bh(&msk->pm.lock);

[Severity: Medium]
Does this removal in mptcp_pm_nl_subflow_destroy_doit() make two mptcp_join.sh
subtests fail when run exactly at this commit?

In userspace_tests() from tools/testing/selftests/net/mptcp/mptcp_join.sh,
"userspace pm add & remove address" still expects ID 10 to be gone after its
subflow has been destroyed:

	userspace_pm_chk_dump_addr "${ns1}" \
		"id 20 flags signal 10.0.3.1" "after rm_sf 10"

The later empty dump and the local_addr_used 0 check in the same subtest depend
on this too.

"userspace pm create destroy subflow" expects an empty dump while ID 20 is now
kept, both here and in the "after error" dump:

	userspace_pm_chk_dump_addr "${ns2}" \
		"" \
		"after rm_sf 20"

The commit message says that the selftests are adapted in the next patches,
and this one looks resolved later in the series by "selftests: mptcp: join:
explicitly remove userspace pm addresses".

Could the test change be ordered or squashed so that these subtests keep
passing at each commit, e.g. for bisection?

[Severity: Medium]
Is there a similar temporary failure with userspace_pm.sh at this commit?

test_subflows() and test_subflows_v4_v6_mix() in
tools/testing/selftests/net/mptcp/userspace_pm.sh use the hard-coded local
ID 23 to create subflows, destroy them with dsf, and never remove ID 23.

The entry now stays in the list after the dsf, so a later announcement of the
same address with another ID on the same connection conflicts with it:

	ip netns exec "$ns1" ./pm_nl_ctl ann 10.0.2.1 token "$server4_token" id\
	   $server_addr_id

test_subflows_v4_v6_mix() also reuses ID 23 for an IPv4 address while it is
still linked to an IPv6 address on the same connection:

	ip netns exec "$ns2" ./pm_nl_ctl csf lip 10.0.2.2 lid 23 rip 10.0.2.1 rport\
	   $app6_port token "$client6_token"

mptcp_userspace_pm_append_new_local_addr() returns -EINVAL when only the
address or only the ID matches an existing entry, so these commands would be
rejected with "did not match address and id", and the event checks after them
would fail.

This also looks resolved later in the series, by "selftests: mptcp: userspace:
clear local address entries", which adds a clear_local_addr() helper and calls
it with ID 23 after the create/destroy sequences.

>  	mptcp_subflow_shutdown(sk, ssk, RCV_SHUTDOWN | SEND_SHUTDOWN);
>  	mptcp_close_ssk(sk, ssk, mptcp_subflow_ctx(ssk));
>  	MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_RMSUBFLOW);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b%40kernel.org
