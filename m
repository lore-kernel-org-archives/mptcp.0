Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089153;
	b=pA/rGXdepiQdBoCnx40XcoTdo1unPTIGOw9ta9IJdHUSoHVxPAIEZ2G1/26RNa4tfNpO
	 xUSgWyrNcUXgFVKr3DMDlYZuhtaA2c+TqHJaYXoSdNfSjsDO0HDyPT2wnbUgS3ypmxMtR
	 5WVzm9Up1sM2rql7UavaphJ1sw2Iyx/OgeInexAgK6RWp1bT1zZGBbco3FOzY2CyjSJuz
	 sBK20iW0U4UhiNOjxe5FVuPnjj4u1Ic6Irnn4kuaN3GttOBhjGtdtEOIjjKBvz0kwXdp7
	 Xk8TGVRmNmYIwpD8n59IFGMn16QaQmLLvBP8BJZEOJkLoytm8qdw8DhoPWMe8VMXJnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089153;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7sY0MCVEI1rohkHAzvi+yZn3H9+EZbqw24f1lvcUTGU=;
	b=QiYdY6iUa36yPTa0rKSh3/kVFVbSXqfC0K/ABQeXjYBjPTtRPFKhjJjxcUdHR3Pdyy31
	 D1PrAy1J9/gGAOHQa/7HlseyE3EPE+spNEHj9VLS4LRSucWHE0ZDeQcj9N77LzIwjXg8R
	 f9HgU8gu0Hkx87NhYwJkpgxAhb7CoynNlIdPboLzTcrMGysHM/UGU2XwgwSKFbuyeZ5Br
	 m5Q6dJ6Dm905hhDH3K2D/2uI7+0gIW7bQP5aLTafnOOUxP/hjZEu6L2lJ0XE5bZaE32dm
	 9oqYXqBOTVB+jfGimiluf4gDe3trp/FW5ayD6MAB2SsQh9XBNL4JCeSeoiu0Te6D1Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdAGJirK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B1A606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 05:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdAGJirK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6E651F000D9;
	Thu, 24 Dec 2026 05:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798089153;
	bh=7sY0MCVEI1rohkHAzvi+yZn3H9+EZbqw24f1lvcUTGU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WdAGJirKjBJWWbI2ikRBcRUeLQGTOU/WahbaIg6pT6fxLzJ2Z7qSJ5WhVHtb9QfEN
	 aUaRo36yrGTw3QvlrCZ26RssCebqyve+RBHkEaeK2vxlmg4XRBSxkJ6XgRLhdDb1Rb
	 iTwiLrduefi/Dfp6UhC3zkS6CWkF/OVxujdie77ZbqyMf0nFkMk8xFIQIDdeWdp4kx
	 +DuR2JnNPAWA2a47IObXu8Sv9x0U4B+CaebrSZK+fuL3kSyOA49Ea9hTuSteP8lrGJ
	 0AcsNiA1hrGXkMUn+A9wySW7CQiSB+0X8ZomhjpQp4Cc0gT5WJKfwOoBmNQMLGA6H9
	 RbVpOhx+mC5tg==
Subject:
 Re: [PATCH mptcp-net 05/13] mptcp: forbid fallback when queuing an MP_JOIN
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, quanyeyang@proton.me, cuitao@kylinos.cn,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 05:12:32 +0000
Message-ID: <179808915239.3131.2645353029769435378@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-5-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-5-1869f51c504b@kernel.org>
X-sashiko-severity: High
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

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] At this commit, the protection added in mptcp_finish_join()
  (allow_infinite_fallback = false at queue time) is undone if…

Pre-existing issues:
- [High] At this commit, mptcp_subflow_joined()
  (net/mptcp/protocol.c:1087) unconditionally sets subflow->map_seq =…
- [Low] This problem wasn't introduced by this patch, but the comment on
  fallback_lock in struct mptcp_sock (net/mptcp/protocol.h:390-393) says…

--

mptcp: forbid fallback when queuing an MP_JOIN

This commit forbids the fallback to TCP as soon as a passive MP_JOIN subflow
is queued on the join list, instead of waiting for the MPTCP socket to be
released. It also rejects the subflow at that time if the MPTCP socket is no
longer established, or if new subflows are not allowed anymore.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index e5b25cdd8e591..38e17fbc1bd91 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -4361,14 +4361,24 @@ bool mptcp_finish_join(struct sock *ssk)
>  			mptcp_sock_check_graft(parent, ssk);
>  		}
>  	} else {
> -		sock_hold(ssk);
> -		list_add_tail(&subflow->node, &msk->join_list);
> -		__set_bit(MPTCP_FLUSH_JOIN_LIST, &msk->cb_flags);
> +		/* its data can be received before flushing the join list */
> +		spin_lock_bh(&msk->fallback_lock);
> +		ret = inet_sk_state_load(parent) == TCP_ESTABLISHED &&
> +		      msk->allow_subflows;

[Severity: Low]
This is a pre-existing issue, but should the comment on fallback_lock in
struct mptcp_sock say allow_subflows instead of allow_join?

mptcp_finish_join() reads allow_subflows under this lock here, while the
comment names a field that does not exist:

net/mptcp/protocol.h:struct mptcp_sock {
	...
	spinlock_t	fallback_lock;	/* protects fallback,
					 * allow_infinite_fallback and
					 * allow_join
					 */

> +		if (ret)
> +			msk->allow_infinite_fallback = false;

[Severity: High]
Can mptcp_disconnect() undo this while the MP_JOIN ssk is still on
msk->join_list?

If disconnect(AF_UNSPEC) owns the msk, and the third ACK of an MP_JOIN is
processed before the msk is moved to TCP_CLOSE, the ssk is queued here.
mptcp_destroy_common() then only walks conn_list, and relies on a later
flush:

net/mptcp/protocol.c:mptcp_destroy_common() {
	...
	/* join list will be eventually flushed (with rst) at sock lock release time */
	mptcp_for_each_subflow_safe(msk, subflow, tmp)
		__mptcp_close_ssk(sk, mptcp_subflow_tcp_sock(subflow), subflow, 0);
	...
}

But the caller allows the fallback again, and drops the pending
MPTCP_FLUSH_JOIN_LIST request:

net/mptcp/protocol.c:mptcp_disconnect() {
	...
	mptcp_destroy_common(msk);
	...
	msk->allow_subflows = true;
	msk->allow_infinite_fallback = true;
	WRITE_ONCE(msk->flags, 0);
	spin_unlock_bh(&msk->fallback_lock);

	msk->cb_flags = 0;
	...
}

With no flag set and no backlog to spool, mptcp_release_cb() stops before
looking at join_list, so the ssk stays established and is not reset.

If the peer then sends data with a bad checksum on this ssk, is the warning
from the commit message reachable again in mptcp_subflow_fail()?

net/mptcp/subflow.c:mptcp_subflow_fail() {
	...
	if (WARN_ON_ONCE(ssk != READ_ONCE(msk->first)))
		return false;
	...
}

Similarly, with data without DSS, can mptcp_try_fallback() succeed in
subflow_check_data_avail() instead of having the subflow reset?

This looks to be fixed later in this series by "mptcp: close the subflows
from the join list", which flushes join_list from mptcp_destroy_common(),
before the fallback is allowed again. Is it worth mentioning this dependency
in the commit message, or moving that patch before this one?

> +		spin_unlock_bh(&msk->fallback_lock);
>  
> -		/* In case of later failures, __mptcp_flush_join_list() will
> -		 * properly orphan the ssk via mptcp_close_ssk().
> -		 */
> -		mptcp_sock_check_graft(parent, ssk);
> +		if (ret) {
> +			sock_hold(ssk);
> +			list_add_tail(&subflow->node, &msk->join_list);
> +			__set_bit(MPTCP_FLUSH_JOIN_LIST, &msk->cb_flags);

[Severity: High]
This isn't a bug introduced by this patch, but can the deferred flush
overwrite a DSS mapping which is already in use on this subflow?

It seems to come from 55b47ca7d808 ("mptcp: fix active subflow
finalization").

If the peer sends the first part of a mapping while the ssk is on
join_list, get_mapping_status() installs it:

net/mptcp/subflow.c:get_mapping_status() {
	...
	subflow->map_seq = map_seq;
	subflow->map_subflow_seq = mpext->subflow_seq;
	subflow->map_data_len = data_len;
	subflow->map_valid = 1;
	...
}

When the msk is released, the join is finalised:

mptcp_release_cb()
  __mptcp_flush_join_list()
    __mptcp_finish_join()
      mptcp_subflow_joined()

and map_seq is set without looking at map_valid:

net/mptcp/protocol.c:mptcp_subflow_joined() {
	mptcp_subflow_ctx(ssk)->map_seq = READ_ONCE(msk->ack_seq);
	...
}

If this mapping does not start at msk->ack_seq, a next segment repeating the
same DSS no longer matches the current mapping in get_mapping_status(). Is
the valid subflow then reset?

If the DSS is not repeated, are the remaining bytes placed at the wrong
MPTCP-level offset?

With checksums enabled, validate_data_csum() would also use the wrong
map_seq:

net/mptcp/subflow.c:validate_data_csum() {
	...
	csum = __mptcp_make_csum(subflow->map_seq,
				 subflow->map_subflow_seq,
	...
}

This looks to be fixed later in this series by "mptcp: keep mapping when
flushing the join list", which only sets map_seq when map_valid is not set.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b%40kernel.org
