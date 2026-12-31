Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696993;
	b=PpLzo12INW/9P1FUjWDgZA8GnGiHIAS0ys+udaPYYUfG5ehXGuLbJpnf82MQg6C1fxsf
	 vipHabIAb+3H5MjXWK2feGyPpMCLqBf9UGMk9LAtfSskNMEvy/w8FMuMOzjcRKaVFCGn8
	 juAhtTj1iYBKNVEj6N/Nl2HLJUZ+gWsADYwwx0XpLIpjD1Fcn5TofNJ0qf56+oz+pvBtQ
	 I4uGknU9ECGMCDx6ZprTFzpk3b+nfCTeZ1teDDStNmC7gT8lmlV48kHCF5hWYf8Bci2wx
	 u+9GBBqUPmup8hzjzOHMValzb6AgQWeFbD8ZWRhYe5SDDUQF7sws1zcEOgQnushLbRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696993;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=k6afVULF5dziOsb309bXi0ubjWHGv5qw4TbwxmrCnUs=;
	b=0dXHUclX3C5SChyJCCXuBCxDI6CJeyydZcOUnyNRO7NyZlYP9fNqxgIsjdgVcO3Eu9Ea
	 5yU6+5Gjl/w6PMMsf0umbG9qxD4oDsAYdefulhe8cLcOvwM56EiRrNt8MDiAr2rTBc9Gd
	 KoS3h1Xse8vTfeVX7/DljpT/N2P7PdWinQSOMpkgXRdmGs1SzItSaZJXvnOKYMRmWkBqx
	 wxY4kTTJLdkn5Bi7MF7GB4J1Yg3bvsRPg/3yVsd4LePrOjeKCIm8s6shEYjRi7rY7d55j
	 VScwCRxnjUGN8i3sFDJpy43EaoPjMtmMEjwKj92Vu9833XlQ2CThC1fVVdZvf3zsubA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oruVsGGQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40568606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 06:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oruVsGGQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B830B1F000DB;
	Thu, 31 Dec 2026 06:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696993;
	bh=k6afVULF5dziOsb309bXi0ubjWHGv5qw4TbwxmrCnUs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oruVsGGQhsUu36/CmIqBBXGpYIo44iGuh5n7wHki6/14o6DBDFckygma3OcFKwmqF
	 QHOx1I5lzl47ZgcdBjgnY4NcBp++MeDzTRwkHUz8+ENl65gDqx4JUqaXb99qyPkAxU
	 acV61qid1U+xySPSveRLfPg/R4VuklQj77j6LYO4t2VDv7zy5Uhrk5PkAGqV7w4Ei5
	 3L9l4GFq00Bgm+n3LfpvPrUmPBwptLKCg4zG7/x1cWbTXpGtuu7PxYjdVyKYOXzKLU
	 YjEGl9zqKS2MezpNaA4SL637W3vc6ydbkFiW8T3khSBP3jBXdpv/0MjyD6lhjvsDr3
	 GPaBYswhgGM1w==
Subject: Re: [PATCH mptcp-next mptcp-net v10 12/19] mptcp: pm: count
 re-announced addr only once
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 31 Dec 2026 06:03:12 +0000
Message-ID: <179869699230.3131.9768884341155066930@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-12-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-12-446ff86ebfbd@kernel.org>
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

- [Low] mptcp: u8 wraparound of add_addr_signaled in
  mptcp_pm_announced_alloc()

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_announced_alloc() (net/mptcp/pm.c) reuses an existing…
- [Medium] This problem wasn't introduced by this patch, but at this
  commit SUBFLOW_DESTROY or a failed SUBFLOW_CREATE can free the local…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_announce_doit() (net/mptcp/pm_userspace.c) returns success…

--

mptcp: pm: count re-announced addr only once

This commit moves the add_addr_signaled increment into
mptcp_pm_announced_alloc(), so that it only happens when a new entry is added
to the list of announced addresses. Announcing the same address again with the
userspace PM no longer leaves the counter exposed via mptcpi_add_addr_signal
elevated after the address is removed.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index b5ed5b21f2e29..813bf9ffd349e 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -451,6 +451,7 @@ bool mptcp_pm_announced_alloc(struct mptcp_sock *msk,
>  		return false;
>  
>  	list_add(&add_entry->list, &msk->pm.anno_list);
> +	msk->pm.add_addr_signaled++;

[Severity: Low]
This is a minor accounting issue, and the notes below the commit message
already mention it, but can add_addr_signaled wrap here when all the
address IDs are announced with the userspace PM?

add_addr_signaled is a u8, and it is now incremented for each new
anno_list entry, including the one for ID 0. The notes describe the wrap
as not new, but mptcp_pm_nl_announce_doit() used to reject ID 0, which
limited the list to 255 distinct entries (IDs 1 to 255). Earlier in this
series, ID 0 became valid when it is explicitly set and has no port, so
256 entries can now be announced at the same time:

    ANNOUNCE(id 0), ANNOUNCE(id 1), ..., ANNOUNCE(id 255)
        256 entries in anno_list, add_addr_signaled wraps to 0
    REMOVE(one of them)
        add_addr_signaled -= anno_nr, back to 255

While the 256 addresses are announced, mptcp_diag_fill_info() then
reports mptcpi_add_addr_signal as 0 via MPTCP_INFO and 'ss -iM'.

The impact is limited to the exposed info: the userspace PM does not use
this counter to take decisions, and it is correct again once an address
has been removed. Still, this patch is about making this counter
reliable.

mptcpi_add_addr_signal is a __u8 in the uAPI, so it cannot represent 256
in any case. Would it make sense to use a wider type for the internal
counter and cap the value in mptcp_diag_fill_info(), or to leave ID 0
out of the count, similar to what is done for local_addr_used? If this
is left as is on purpose, could the notes mention that the 256th
distinct address is only reachable since ID 0 can be announced?

[Severity: Medium]
This is a pre-existing issue, but can the anno_list entry and its
add_addr_signaled count be left behind when the userspace PM deletes the
matching local address entry?

In net/mptcp/pm_userspace.c, both mptcp_pm_nl_subflow_destroy_doit() and the
connect error path of mptcp_pm_nl_subflow_create_doit() call
mptcp_userspace_pm_delete_local_addr(), which does not look at anno_list:

	list_del_rcu(&entry->list);
	sock_kfree_s(sk, entry, sizeof(*entry));
	msk->pm.local_addr_used--;

For example:

    ANNOUNCE(A1, id 1)
    SUBFLOW_DESTROY of a subflow using A1, or a failed SUBFLOW_CREATE from A1
        local entry freed; anno_list entry, timer and counter kept
    REMOVE(id 1)
        mptcp_pm_nl_remove_doit() exits at if (!match), no RM_ADDR sent
    ANNOUNCE(A2, id 1)
        accepted, a second anno_list entry is added

Could repeating this sequence keep growing anno_list with GFP_ATOMIC
allocations that are not charged to the socket option memory, and wrap the u8
counter?

The entries are still freed in mptcp_pm_destroy(). Both triggers also appear
to be removed later in the series, by "mptcp: pm: userspace: keep known addr
on connect error" and "mptcp: pm: userspace: keep addr on subflow destroy".

>  
>  	add_entry->addr = *addr;

[Severity: Medium]
This isn't a bug introduced by this patch, but should add_entry->addr also be
refreshed when mptcp_pm_announced_alloc() reuses an existing entry?

mptcp_pm_announced_lookup() compares the address and port, not the ID, and the
existing-entry branch skips the assignment above:

	add_entry = mptcp_pm_announced_lookup(msk, addr);
	if (add_entry) {
		...
		goto reset_timer;
	}

At this commit, the following sequence seems possible:

    ANNOUNCE(A, id 1)
    SUBFLOW_DESTROY, or a failed SUBFLOW_CREATE
        local entry for A freed, anno_list entry kept with id 1
    ANNOUNCE(A, id 2)
        first ADD_ADDR sent with id 2, entry->addr.id is still 1

When the echo for id 2 arrives, this check in mptcp_pm_announced_del_timer()
does not match, so the timer is not stopped:

	if (entry && (!check_id || entry->addr.id == addr->id)) {

Would mptcp_pm_add_addr_timer() then retransmit the ADD_ADDR with the stale
id 1?

This no longer looks reachable at the end of the series, once "mptcp: pm:
userspace: keep addr on subflow destroy" and "mptcp: pm: userspace: keep known
addr on connect error" are applied. An announced address then keeps its local
entry, and mptcp_userspace_pm_append_new_local_addr() rejects the same address
and port with another ID.

>  	add_entry->sock = msk;

[ ... ]

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 759a054ef5194..ae7227a254d4f 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -292,7 +292,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  	spin_lock_bh(&msk->pm.lock);
>  
>  	if (mptcp_pm_announced_alloc(msk, &addr_val.addr)) {
> -		msk->pm.add_addr_signaled++;
>  		mptcp_pm_announce_addr(msk, &addr_val.addr, false);
>  		mptcp_pm_addr_send_ack(msk);
>  	}

[Severity: Medium]
This is a pre-existing issue, but can mptcp_pm_nl_announce_doit() report
success to userspace when no ADD_ADDR has been queued?

There seem to be two cases, both followed by an unconditional err = 0:

- mptcp_pm_announced_alloc() returns false, for example when its GFP_ATOMIC
  allocation fails, and the block above is only skipped.

- mptcp_pm_announce_addr() returns -EINVAL because MPTCP_ADD_ADDR_SIGNAL is
  still set from a previous announcement, and the result is ignored.

The second case can happen on an established connection without any active
subflow. mptcp_pm_addr_send_ack_avoid_list() then returns without sending an
ACK, so the first ADD_ADDR stays pending when another address is announced.

With a non-zero ADD_ADDR timeout, the timer can still send the address later.
With a zero timeout, mptcp_pm_announced_alloc() does not arm the timer:

	timeout = mptcp_adjust_add_addr_timeout(msk);
	if (timeout)
		sk_reset_timer(sk, &add_entry->timer, jiffies + timeout);

Is the address then listed and counted in add_addr_signaled, but never sent?

The notes below the commit message already list the missing error when the
ADD_ADDR cannot be queued as not handled. Could the error be returned to
userspace in a follow-up?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd%40kernel.org
