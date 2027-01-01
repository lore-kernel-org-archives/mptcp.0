Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802249;
	b=IKHN3xbiVZjimK4C4EOyjxQC3naNVGySj0MYTBvxqcb0eUlRrUFwKttDlCo1KimrkjA2
	 Siy8mCifl5VGaa/WBUcLeypMRXd7bcBlstCI1WSizmjXkhnpYxkVJyY8AVzLLy1B47NfN
	 BZ0VaqZakL6BPhKg0xbb3ITRqWoj3+t4IZXtTFSsUAK9XaLcBvYn7zmkcZsHkSHtd//2m
	 ZMX9+bAa/u95KkWmhIoeLqnO+t/+T5iRdzorFZRw5NdvohKWJ8Y9HZlzyEBqiT6N+OZqF
	 JWAPPRBLhzi1vcUNBHy2I/Odr5GcU4bhoM4Vt6b43LOZyPNVndMxs6We5Pd1YNPDCZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802249;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=svkf1l4cjgiRsO+YJumN8m4KhFGiQFf7KcoDSU/6Om0=;
	b=UW2fi+i77cKSELrhA0R5FPWtqlN0/jHfqNWWefGZpO60osFtyNQP8+naT/B0SVyIfSzF
	 hA9uYwcOuzJ1f5HvsgoHZHrdvgIh/rqd9VzisuF4S3jPtvVAxHIBmbPuUk8uDSahxgtVt
	 V13zqNwHY3Savm1eKRB2r/F/abwT2cnwm5hPlFPY8La3DkB0ddLxGtSBfOCozb3aZjZaX
	 V+qMMXHZT9jFkdCORBwtHnQvnPaC2SFxWcc1MkGta+JDCwH5qjVnF26IpjAn1KcSL2c3g
	 lzxYWVlHHe758zxs8A+hH7L3eFsnDFTzr42k3n0ToQ0I4kIAlVSLv53C34KKBwr0Dlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ozW6Vb/3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C7C606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozW6Vb/3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C2541F000D3;
	Fri,  1 Jan 2027 11:17:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802249;
	bh=svkf1l4cjgiRsO+YJumN8m4KhFGiQFf7KcoDSU/6Om0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ozW6Vb/34ZPUiwDbiQtO0+o6HasYEiEcnB9Lr8SPBiLTqwZ6a1d8iXxmGz6k1ejub
	 0htVCWJkPaXF6tcfk2bM+pm8heno7dpYZDk05+bdqygvWHn/b0TWFcpx1ninK7KhF0
	 TaC1WftHuk/5g2NJc0CNL7qg9ClvdyVw1jN3I1hqXjfHTru/GpU0OsfC868Igd8l7y
	 H3teeK3UGL4RtcgIs3yAyowAgHz3Z4+xt3cFbSbzFObhxZM1e6dlyzL4Knrbo+ATU+
	 iq0DjqdeQySt3yWbHvlu0gs9aTnVBDsKdQ4qZI33zYg05TEqvKAoyf19XO5Aixlhnk
	 iDLm9JQ4BnjIQ==
Subject: Re: [PATCH mptcp-net v11 07/21] mptcp: pm: userspace: no ID0
 exception for RM_ADDR
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:28 +0000
Message-ID: <179880224877.3131.457338295186312704@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-7-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-7-22f201fcdea3@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 9 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch lets ordinary userspace-PM operations trigger the
  WARN_ON_ONCE(msk->pm.add_addr_accepted == 0) in mptcp_pm_nl_rm_addr()…
- [Medium] is_init_id0() treats any entry with ID 0 and port 0 as the
  initial address.
- [Medium] With the userspace PM, mptcp_pm_get_local_id() can now fail
  for the initial address, where it previously always returned 0 without…
- [Medium] MPTCP_PM_CMD_REMOVE for ID 0 can report success and drop the
  ID0 entry although the RM_ADDR was rejected.
- [Medium] An MP_JOIN SYN that is later rejected can still add the
  initial address back with ID 0 after the daemon removed it.
- [Medium] An incoming subflow can be established with ID 0 after the ID0
  entry has been removed.
- [Medium] An MP_JOIN lookup for a previous connection can add an address
  entry after mptcp_disconnect() has reset the PM state for the next…
- [Medium] mptcp: retried mptcp_connect() leaks ID 0 entry on
  tcp_connect() failure
- [Medium] mptcp: mptcp_pm_has_subflow_saddr() ignores local_id when
  removing ID0

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but an incoming
  MP_JOIN SYN can race with the destruction or disconnection of the msk…
- [Medium] At this commit, mptcp_pm_nl_remove_doit() unlinks and frees a
  local address entry without decrementing msk->pm.local_addr_used,…

--

mptcp: pm: userspace: no ID0 exception for RM_ADDR

This commit drops the special case used by the userspace PM to remove ID 0,
now that the initial address has its own entry in the local address list.
mptcp_pm_get_local_id() also stops returning 0 directly for the initial
address with the userspace PM, and takes the ID from this list instead,
adding the entry back if it is missing.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index e67fe5d9b63ed..7eddf0c2d744d 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -1059,11 +1059,12 @@ int mptcp_pm_get_local_id(struct mptcp_sock *msk, struct sock_common *skc)
>  		return -1;
>  
>  	/* The 0 ID mapping is defined by the first subflow, copied into the msk
> -	 * addr
> +	 * addr. With the userspace PM, it is in the list of local addresses.
>  	 */
>  	mptcp_local_address((struct sock_common *)msk, &msk_local);
>  	mptcp_local_address((struct sock_common *)skc, &skc_local.addr);
> -	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false))
> +	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false) &&
> +	    !mptcp_pm_is_userspace(msk))
>  		return 0;

[Severity: Medium]
Can a failed connect() now leave an ID0 entry behind in the list of
local addresses, when the MPTCP socket is reused?

After mptcp_disconnect(), or after a previous connect error,
mptcp_subflow_ctx_reset() sets the local_id of msk->first back to -1,
while the msk can still have its previous, or bound, source address. If
the next connect() uses the same source address, the ID is looked up
before the SYN is sent:

mptcp_connect()
  tcp_v4_connect()
    tcp_connect()
      subflow_rebuild_header()
        subflow_chk_local_id()
          mptcp_pm_get_local_id()
            mptcp_userspace_pm_append_new_local_addr()

Before this patch, 0 was returned here without touching the list. Now,
an entry with this address, ID 0 and no port is allocated, and charged
to sk_omem_alloc.

If tcp_connect() fails after that, e.g. with -ENOBUFS when
tcp_stream_alloc_skb() fails, or with -ECONNREFUSED, the error path in
mptcp_connect() destroys the token and resets the subflow context, but
it doesn't remove this entry. It then stays in
userspace_pm_local_addr_list until the next disconnect, or until the
socket is destroyed.

If the application calls connect() again, and another source address is
picked, mptcp_pm_userspace_add_id0() fails with -EINVAL because ID 0 is
still linked to the old address. A MPTCP_PM_CMD_REMOVE for ID 0 would
then only drop this stale entry, without sending a RM_ADDR for the
initial address which is really used.

This looks the same at the end of the series. Should the list be cleaned
up in the error path of mptcp_connect()? Or should this lookup not add
an entry for the initial subflow, and leave that to
mptcp_pm_userspace_add_id0() once the connection is created?

[Severity: High]
This is a pre-existing issue, but can an incoming MP_JOIN SYN dereference
msk->pm.ops in mptcp_pm_get_local_id() or mptcp_pm_is_backup() after it has
been set to NULL?

subflow_token_join_request() in net/mptcp/subflow.c only holds a reference on
the msk when it calls these two helpers, and both use msk->pm.ops without a
lock or a NULL check:

CPU1 (softirq, MP_JOIN SYN)          CPU2 (close or disconnect)
subflow_token_join_request()
  mptcp_token_get_sock()
                                     mptcp_destroy_common()
                                       mptcp_token_destroy()
                                       mptcp_pm_destroy()
                                         mptcp_pm_ops_release()
                                           msk->pm.ops = NULL;
  mptcp_pm_get_local_id()
    msk->pm.ops->get_local_id()

The MPTCP_PM_DESTROYING check in mptcp_userspace_pm_append_new_local_addr() is
only reached after this dereference.

mptcp_pm_is_backup() already had this problem for every address. With this
patch, the initial address with the userspace PM no longer returns before the
dereference in mptcp_pm_get_local_id() either.

The same accesses are still there at the end of the series. Should pm.ops be
protected against lookups that got the msk before the token was removed?

[Severity: Medium]
Can regular userspace PM operations now trigger the WARN_ON_ONCE() in
mptcp_pm_nl_rm_addr() on a peer using the in-kernel PM?

The sequence would be:

  - the daemon announces the initial address and port with ID X
  - the peer creates an extra subflow to this address, and now gets X as
    join_id instead of 0, stored in subflow->remote_id
  - the daemon removes ID X, and RM_ADDR(X) is sent

On the peer, mptcp_pm_rm_addr_or_subflow() then finds a request_join subflow
with remote_id X, and calls:

net/mptcp/pm_kernel.c:mptcp_pm_nl_rm_addr() {
	if (rm_id && !WARN_ON_ONCE(msk->pm.add_addr_accepted == 0)) {
    ...
}

add_addr_accepted is still 0 if the ADD_ADDR was not accepted because of the
limits, or if mptcp_pm_nl_add_addr_received() returned early because
has_subflow_daddr() matched the initial subflow. Before this patch, remote_id
was 0 and RM_ADDR(X) didn't match any subflow.

This is mentioned below the '---' line, with a fix to be sent separately:
"mptcp: pm: kernel: no warn on unexpected RM_ADDR". The WARN_ON_ONCE() is
still there at the end of the series.

Could this fix be sent before this patch, or be listed with the other
dependencies in the commit message?

[Severity: Medium]
Is it expected that mptcp_pm_get_local_id() can now fail for the initial
address with the userspace PM?

It previously returned 0 without any allocation. If the address has no entry
in the list, mptcp_userspace_pm_append_new_local_addr() now needs a free ID,
and this allocation to succeed:

		e = sock_kmemdup(sk, entry, sizeof(*entry), GFP_ATOMIC);
		if (!e) {
			ret = -ENOMEM;
			goto append_err;
		}

The entry can be missing if the daemon removed ID 0, if
mptcp_pm_userspace_add_id0() could not allocate it, or after
mptcp_disconnect().

On -ENOSPC or -ENOMEM, an MP_JOIN to the initial address is reset by
subflow_check_req(). For a reused MPTCP socket, the error goes through
subflow_chk_local_id() and the rebuild_header() callback, and tcp_connect()
returns -EHOSTUNREACH.

The commit message only mentions that removing a missing ID0 entry is refused.
Would it make sense to fall back to ID 0 here when it is not linked to another
address, or to describe these failures as well?

[Severity: Medium]
Can an MP_JOIN SYN that ends up being rejected add the initial address back
with ID 0, after the daemon has removed it?

In subflow_check_req(), the ID lookup is done before the port check:

		subflow_req->msk = subflow_token_join_request(req);
    ...
		if (subflow_use_different_sport(subflow_req->msk, sk_listener)) {
    ...
			if (!mptcp_pm_announced_has_ssk(subflow_req->msk, sk_listener)) {
    ...
				return -EPERM;

With a valid token and a port that was not announced, the lookup inserts the
initial address with ID 0 and no port, then the SYN is rejected. The entry is
not removed on this error path.

If the daemon then uses this address without a port and with another ID in an
announce or subflow create command, addr_match is set without id_match in
mptcp_userspace_pm_append_new_local_addr(), and the command fails with
-EINVAL. The entry is also skipped by mptcp_userspace_pm_dump_addr(), so the
daemon cannot see it in the dump.

The notes below the '---' line say this is the same as with the other
addresses. Could the insertion be delayed until these checks have passed?

[Severity: Medium]
Can an MP_JOIN received for a previous connection also add the old initial
address to the list of the next one, when the socket is reused?

CPU1 (softirq, MP_JOIN SYN)          CPU2
subflow_token_join_request()
  mptcp_token_get_sock()
                                     mptcp_disconnect()
                                       mptcp_destroy_common()
                                       mptcp_pm_data_reset()
                                         clears MPTCP_PM_DESTROYING
                                         sets pm.ops again
  mptcp_pm_get_local_id()
    mptcp_userspace_pm_append_new_local_addr()
      list_add_tail_rcu()

Nothing checks that this is still the same connection after the reset. ID 0
can then be linked to the old address, and the entry added by
mptcp_pm_userspace_add_id0() is refused if the new source address is
different.

Before this patch, the initial address returned 0 without touching the list.
The notes below the '---' line mention this case as possible in theory. Later
in the series, "mptcp: pm: userspace: no cmd after a disconnect" adds a token
check, but only for the Netlink commands.

Could a similar check be done for the MP_JOIN path?

>  
>  	skc_local.addr.id = 0;
> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 959b53a90b5ad..150fe25810b54 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -93,8 +93,15 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
>  		unsigned int id;
>  
>  		if (!entry->addr.id && needs_id) {
> -			id = find_next_zero_bit(id_bitmap,
> -						MPTCP_PM_MAX_ADDR_ID + 1, 1);
> +			struct mptcp_addr_info msk_local;
> +
> +			/* ID 0: only for the initial address, if still free */
> +			mptcp_local_address((struct sock_common *)msk, &msk_local);
> +			if (!mptcp_addresses_equal(&msk_local, &entry->addr, false))
> +				__set_bit(0, id_bitmap);

[Severity: Medium]
Should this rule also apply when the ID is explicitly set by the daemon?

The comment says that ID 0 is only for the initial address, but this is only
enforced when needs_id is true. The other branch takes the ID as is:

		} else {
			id = entry->addr.id;
		}

With this patch, MPTCP_PM_CMD_REMOVE can unlink the real ID0 entry. If the
daemon then sends MPTCP_PM_CMD_SUBFLOW_CREATE with another local address and
ID 0, mptcp_pm_nl_subflow_create_doit() clears the port of the entry, and it
is accepted here.

This entry is then seen as the initial one, because of:

static bool is_init_id0(struct mptcp_pm_addr_entry *entry)
{
	return entry->addr.id == 0 && entry->addr.port == 0;
}

As a result, it is not counted in local_addr_used, and it is skipped by
mptcp_userspace_pm_dump_addr(), while mptcp_userspace_pm_get_addr() for ID 0
returns it.

At this commit, mptcp_userspace_pm_delete_local_addr() also keeps such an
entry after a connect error. This part is fixed later in the series by
"mptcp: pm: userspace: keep known addr on connect error" and "mptcp: pm:
userspace: keep addr on subflow destroy", but the counter and the dump are not
changed.

Could is_init_id0() compare the address with the one from the msk, or could
ID 0 be refused for other addresses?

> +
> +			id = find_first_zero_bit(id_bitmap,
> +						 MPTCP_PM_MAX_ADDR_ID + 1);
>  			if (id > MPTCP_PM_MAX_ADDR_ID) {
>  				ret = -ENOSPC;
>  				goto append_err;
> @@ -271,37 +278,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  	return err;
>  }
>  
> -static int mptcp_userspace_pm_remove_id_zero_address(struct mptcp_sock *msk)
> -{

[ ... ]

> -	lock_sock(sk);
> -	mptcp_for_each_subflow(msk, subflow) {
> -		if (READ_ONCE(subflow->local_id) == 0) {
> -			has_id_0 = true;
> -			break;
> -		}
> -	}
> -	if (!has_id_0)
> -		goto remove_err;

[Severity: Medium]
Can removing ID 0 now queue a RM_ADDR for this ID, while the only
subflow left on the initial address is using another ID?

The code removed here was looking at subflow->local_id. The generic path
in mptcp_userspace_pm_remove_addr_entry() relies on
mptcp_pm_has_subflow_saddr() instead, which only looks at the address:

		mptcp_local_address(skc, &cur);
		if (mptcp_addresses_equal(&cur, saddr, saddr->port))
			return true;

The ID0 entry has no port, so the ports are not compared, and any
subflow using the same IP address and not in TCP_CLOSE will match. For
example:

  - the initial subflow, with ID 0, is closed
  - another subflow uses the same IP address, but with a specific port
    and ID N
  - the daemon removes ID 0, which has not been announced

If the subflow with ID N is active, the peer gets an unexpected RM_ADDR
for ID 0.

If it is not active, e.g. still in TCP_SYN_SENT or being closed, and
there is no other active subflow, this RM_ADDR stays pending. This has
more annoying consequences:

  - If the daemon then removes ID N, mptcp_pm_remove_addr() drops the
    RM_ADDR that was really needed, and increments
    MPTCP_MIB_RMADDRTXDROP. The entry is already gone, so the command
    cannot be sent again.

  - A new MP_JOIN to the initial address can take ID 0 again, and be
    closed by the peer when the old RM_ADDR is finally sent.

The commit message says that a RM_ADDR is only sent if the address has
been announced, or is still used by a subflow, but here this subflow is
linked to another ID.

This doesn't seem to be changed later in the series. Should the
userspace PM look for a subflow that is not closed and has a local_id
matching entry->addr.id, instead of only comparing the addresses?

[Severity: Medium]
Without this lookup, can a subflow end up using ID 0 while removing this ID is
refused?

subflow_token_join_request() saves the local ID in the request socket when the
SYN is received. If the daemon removes ID 0 before the end of the handshake:

  SYN:      subflow_req->local_id = 0
  daemon:   mptcp_pm_nl_remove_doit() unlinks the ID0 entry
  last ACK: subflow_ulp_clone() copies ID 0 to the new subflow
            mptcp_finish_join() accepts it, without looking at the list

The new subflow is not in conn_list yet when the entry is removed. If the
address was not announced and no other subflow is using it, no RM_ADDR is
sent.

The next MPTCP_PM_CMD_REMOVE for ID 0 then fails in mptcp_pm_nl_remove_doit()
because mptcp_userspace_pm_lookup_addr_by_id() doesn't find the entry. The
code removed here would have found the subflow.

The notes below the '---' line mention that such a subflow is not closed, but
the commit message doesn't. Could the entry be checked again, or added back,
when the join is finalized?

> -
> -	list.ids[list.nr++] = 0;
> -
> -	spin_lock_bh(&msk->pm.lock);
> -	mptcp_pm_remove_addr(msk, &list);
> -	spin_unlock_bh(&msk->pm.lock);
> -
> -	err = 0;

[Severity: Medium]
The error from mptcp_pm_remove_addr() was already ignored here, but the
command could be sent again as long as a subflow had ID 0. Is it OK to lose
this possibility while still reporting a success?

mptcp_pm_nl_remove_doit() now unlinks the ID0 entry first, then calls
mptcp_userspace_pm_remove_addr_entry(), which ignores the error returned when
another RM_ADDR is pending:

net/mptcp/pm.c:mptcp_pm_remove_addr() {
    ...
	if (mptcp_pm_should_rm_signal(msk)) {
		MPTCP_ADD_STATS(sock_net((struct sock *)msk),
				MPTCP_MIB_RMADDRTXDROP, rm_list->nr);
		return -EINVAL;
	}
    ...
}

In this case, the peer doesn't get the RM_ADDR for ID 0, the command returns
0, and a second try fails with "address with id 0 not found".

The commit message does say that "the removal can no longer be tried again",
and the daemon can add the entry back before removing it again. The behaviour
is the same at the end of the series.

Could the error be reported to the daemon, and the entry kept, when the
RM_ADDR cannot be queued?

> -
> -remove_err:
> -	release_sock(sk);
> -	return err;
> -}
> -

[ ... ]

> @@ -344,11 +320,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
>  
>  	sk = (struct sock *)msk;
>  
> -	if (id_val == 0) {
> -		err = mptcp_userspace_pm_remove_id_zero_address(msk);
> -		goto out;
> -	}
> -
>  	lock_sock(sk);
>  
>  	spin_lock_bh(&msk->pm.lock);

[Severity: Medium]
This isn't a bug introduced by this patch, but is a decrement of
local_addr_used missing in mptcp_pm_nl_remove_doit() at this point of the
series?

The entry is unlinked a bit further down, without updating the counter:

	list_del_rcu(&match->list);
	spin_unlock_bh(&msk->pm.lock);

while mptcp_userspace_pm_append_new_local_addr() did this when adding it:

		if (!is_init_id0(e))
			msk->pm.local_addr_used++;

mptcpi_local_addr_used is then off by one after each removal of an entry other
than the initial ID0 one, which is not counted.

This is fixed later in the series by "mptcp: pm: userspace: decrement
local_addr_used when remove", so nothing else seems to be needed here.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
