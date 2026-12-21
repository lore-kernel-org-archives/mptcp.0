Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860326;
	b=NHOKecdzbFEJbfqgXxTHHuzauHdnYXRGndjLtJj6PZZfJrXJq2JbKAgl6RBVZDotJLoO
	 t+POcNuuHczCe14gsfkzTzKxyIQLDAP8We0udaiJpr8VtAAPXxYeXaC9fP2sZNio4HaIU
	 1WR6IB6OT1LyOBmHJGTwivsAEjkKEVhSEnuf5ATCoMp/yhkS+vKsSNpjgZVcXXRZ88LoV
	 25V6P9didM9aliZukSXz1wjx2pgm+PcMTH7uv8fKnF9v+gG8JfFbXVtX21aeqLvVZ83PL
	 UOUwLKzQq89J9uKL21NvgXOHGJQe/+UkE7gu8f/yH4WF8Wn48am2VDgqVi1jIYftrkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860326;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iorcBA4UVmr16EbWJlEy7QAYZjfogPj9qty6Y0F0YNw=;
	b=YON3NnLCbUuqxH+FLlLZa+/RS8Batj4TwEy3MyUbSH0NBr1eXDCLDRHSNMU9nn3ACduR
	 orpJFy0Zv7JxaSEWKlOcTpVgYPUAY+T2FFBrr9vlpYIx1MoEZ8C7i35/j+6LLZ0gz2/Xv
	 wf0u/ZP1OV11afcBFvbVOQzQkyD042FbBQHwDbx9CbTnstEIKoYDNKAyOP+uYNyO/qH2r
	 kmS5BcUOPCXldWunXmbGKt3SLzFWN+4hXm7pDnmy3iEMvhJiGw/PGsnf5Zh7qnMHu+THJ
	 OrHFNpRhPoic+s03CozhrRoGLUcZtC4TG1w5hEQHphp3gNjlx58ZcQqxcG8O6wZbjOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sblht/9u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B3C2606A68B
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 13:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sblht/9u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A21E11F000D9;
	Mon, 21 Dec 2026 13:38:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860325;
	bh=iorcBA4UVmr16EbWJlEy7QAYZjfogPj9qty6Y0F0YNw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Sblht/9u7ZqWkMW0z7xxJk5uVPuLykk2tuxJI/GtPsqMMMGy23wNq+sUntelA/nkH
	 ZrZE7sZ1INjVco7knVenEtDPvDsDQ3rPcmcuXU3tYH9XO1zyxAkJNbFWP2yY0ThEVk
	 DanXNqKF8x9/izycjzM7nzP1G8++7TJ2LHnz2DNsCV3Gb6Rf/wnyrLw77hxrkwpQJZ
	 necGAuZ3GGKFPDtxj4Ay+v8ohD28zqGn3/Z/qpO/i8Oqbo1gBOc+iIlq7Nhl/ppJ+V
	 GuHoxB5vewFtjwWkI79CUpD4wKqV5GMhgnQmJOjcXQDWmdcd5VohdK0TT3IEQWe1gE
	 bPmsyBYAn5AgQ==
Subject: Re: [PATCH v17 3/6] mptcp: add MSG_ZEROCOPY support
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Mon, 21 Dec 2026 13:38:45 +0000
Message-ID: <179786032521.3145.17314221914856607648@kernel.org>
In-Reply-To: <ad3a46f332986e48a0842c3f1036c620a98202cc.1797725557.git.geliang@kernel.org>
References: <ad3a46f332986e48a0842c3f1036c620a98202cc.1797725557.git.geliang@kernel.org>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp_sendmsg() in net/mptcp/protocol.c (line 2472) calls
  `net_zcopy_complete(NULL, ubuf, zc)`, but no such function exists…
- [Medium] On subflows without NETIF_F_SG in ssk->sk_route_caps, MPTCP
  reports a zerocopy success when the data was actually copied, which…
- [Medium] mptcp: reusing transmitted rtx_queue tail ubuf delays zerocopy
  notifications
- [Low] mptcp_zcopy_sendmsg() charges the mptcp_zcopy_frag metadata to
  memcg twice.

--

mptcp: add MSG_ZEROCOPY support

This patch adds MSG_ZEROCOPY support to MPTCP sockets. User pages are
pinned with iov_iter_get_pages2() into a new struct mptcp_zcopy_frag,
which embeds struct mptcp_data_frag. Those frags are then attached to
subflow skbs, which share a ubuf_info that is used for completion
notification.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 2c19bd2e620dd..45b3b2cc7085c 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -1452,6 +1563,19 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
>  		return min_t(u64, msk->snd_nxt - data_seq,
>  			     info->limit - info->sent);
>
> +	if (dfrag->ubuf) {
> +		struct mptcp_zcopy_frag *zf = mptcp_zcopy_frag(dfrag);
> +
> +		src = &zf->frags[zf->first];
> +		while (skip >= skb_frag_size(src)) {
> +			skip -= skb_frag_size(src);
> +			src++;
> +		}
> +		page = skb_frag_page(src);
> +		offset = skb_frag_off(src) + skip;
> +	}
> +	zc = dfrag->ubuf && (ssk->sk_route_caps & NETIF_F_SG);
> +

[ ... ]

> @@ -1528,15 +1660,26 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
>
>  	copy = min_t(size_t, copy, info->limit - info->sent);
>
> -	/* like TCP, allow some progress up to tcp_wmem[0] */
> -	avail = tcp_wmem_schedule(ssk, copy);
> -	if (avail <= 0) {
> -		tcp_remove_empty_skb(ssk);
> -		return -ENOMEM;
> +	if (!zc) {
> +		/* like TCP, allow some progress up to tcp_wmem[0] */
> +		avail = tcp_wmem_schedule(ssk, copy);
> +		if (avail <= 0) {
> +			tcp_remove_empty_skb(ssk);
> +			return -ENOMEM;
> +		}
> +		copy = avail;
>  	}
> -	copy = avail;
>
> -	if (can_coalesce) {
> +	truesize = copy;
> +	if (src) {
> +		truesize = mptcp_zcopy_append(skb, src, skip, &copy,
> +					      can_coalesce, zc);
> +		if (!skb_zcopy(skb)) {
> +			skb_zcopy_set(skb, dfrag->ubuf, NULL);
> +			if (zc)
> +				skb_shinfo(skb)->flags |= SKBFL_PURE_ZEROCOPY;
> +		}

[Severity: Medium]
On a subflow without NETIF_F_SG in ssk->sk_route_caps, zc is false but
dfrag->ubuf is set. Is the completion reported to userspace correct in
that case?

The src branch is still taken, so mptcp_zcopy_append() attaches the
pinned user pages as skb frags. skb_zcopy_set() then attaches the msgzc
ubuf as non-pure zerocopy. Nothing clears uarg_to_msgzc(ubuf)->zerocopy.

msgzc ubufs carry SKBFL_DONT_ORPHAN, so skb_orphan_frags() does nothing
for them. When the non-SG device linearizes the skb, the data is copied
but the ubuf stays attached:

validate_xmit_skb()->__skb_linearize()->pskb_expand_head()

The skb is eventually released through
skb_release_data()->skb_zcopy_clear(skb, true). Userspace would then
see ee_code 0 even though the data was copied.

TCP handles the same route explicitly in tcp_sendmsg_locked():

	if (sk->sk_route_caps & NETIF_F_SG)
		zc = MSG_ZEROCOPY;
	else
		uarg_to_msgzc(uarg)->zerocopy = 0;

That path copies at send time and reports SO_EE_CODE_ZEROCOPY_COPIED.

This patch updates Documentation/networking/msg_zerocopy.rst to cover
MPTCP, and that document says the kernel sets COPIED so the application
can stop using MSG_ZEROCOPY. The user pages here also stay pinned until
the MPTCP-level ack, even though no copy is avoided.

Would it make sense to follow TCP here, either by copying for non-SG
subflows or at least by clearing the zerocopy flag on the msgzc?

[ ... ]

> +static ssize_t mptcp_zcopy_sendmsg(struct sock *sk, struct msghdr *msg,
> +				   struct ubuf_info *ubuf, u32 copy_limit)
> +{

[ ... ]

> +	nr_pages = min(nr_pages, space >> PAGE_SHIFT);
> +	overhead = struct_size(zf, frags, nr_pages);
> +	if (!sk_wmem_schedule(sk, overhead))
> +		return -ENOMEM;
> +	zf = kzalloc(overhead, GFP_KERNEL_ACCOUNT);

[Severity: Low]
Is the mptcp_zcopy_frag metadata charged to memcg twice here?

sk_wmem_schedule(sk, overhead) goes through
__sk_mem_raise_allocated()->mem_cgroup_sk_charge() on the socket's
sk_memcg. kzalloc(..., GFP_KERNEL_ACCOUNT) also charges the current
task's memcg as kmem, and sk_mem_charge(sk, overhead) follows later.

dfrag_clear() undoes both with sk_mem_uncharge() and kfree(), so nothing
leaks. Still, each queued zerocopy dfrag is counted twice, and if the
socket's memcg differs from the sender's, the charges land in different
cgroups.

Copy-mode dfrags are carved via skb_page_frag_refill(...,
sk->sk_allocation) without __GFP_ACCOUNT and are accounted only through
socket memory. Would GFP_KERNEL or sk->sk_allocation match the existing
model better?

> +	if (!zf)
> +		return -ENOMEM;

[ ... ]

> @@ -2184,6 +2468,8 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  	}
>
>  out:
> +	if (ubuf)
> +		net_zcopy_complete(NULL, ubuf, zc);

[Severity: Medium]
Where is net_zcopy_complete() defined? I could not find a definition,
macro or declaration anywhere in the tree, either at this commit or at
the end of the series. This call is the only reference.

The ubuf helpers in include/linux/skbuff.h are net_zcopy_put(), which
always passes success as true:

static inline void net_zcopy_put(struct ubuf_info *uarg)
{
	if (uarg)
		uarg->ops->complete(NULL, uarg, true);
}

and net_zcopy_put_abort() plus skb_zcopy_clear().

With CONFIG_MPTCP=y, this looks like it would fail to build with an
implicit function declaration. That would also make this commit and the
later ones in the series hard to bisect.

The commit message says:

    Pass the zerocopy status to net_zcopy_complete() so that a copy
    fallback is reported with SO_EE_CODE_ZEROCOPY_COPIED for the entire
    completion range, including earlier sends sharing the same ubuf.

No prerequisite patch adding this helper is mentioned. Should the helper
be added here or in a declared prerequisite? Another option is the TCP
approach: clear uarg_to_msgzc(ubuf)->zerocopy when !zc, then call
net_zcopy_put(ubuf).

>  	release_sock(sk);
>  	return copied;

[ ... ]

> @@ -2113,28 +2257,152 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
>  	}
>  }
>  
> +/* Consume at most one iovec segment. Keep one page reference per
> + * contiguous range within a folio, as TCP does for its skb frags.
> + */
> +static int mptcp_zcopy_get_pages(struct mptcp_zcopy_frag *zf,
> +				 struct iov_iter *iter, u32 limit,
> +				 int max_pages)
> +{
> +	struct page *pages[MAX_SKB_FRAGS];
> +	size_t off, left;
> +	ssize_t len;
> +	int i = 0;
> +	int nr;
> +
> +	len = iov_iter_get_pages2(iter, pages, limit, max_pages, &off);
> +	if (len <= 0)
> +		return -EFAULT;
> +
> +	nr = DIV_ROUND_UP(off + len, PAGE_SIZE);
> +	left = len;
> +	while (left) {
> +		struct folio *folio = page_folio(pages[i]);
> +		size_t offset, bytes;
> +		int refs = 1;
> +
> +		if (unlikely(folio_size(folio) > U32_MAX)) {
> +			iov_iter_revert(iter, left);
> +			release_pages(pages + i, nr - i);
> +			break;
> +		}
> +		while (i + refs < nr &&
> +		       page_folio(pages[i + refs]) == folio &&
> +		       pages[i + refs] == pages[i + refs - 1] + 1)
> +			refs++;
> +
> +		offset = folio_page_idx(folio, pages[i]) * PAGE_SIZE + off;
> +		bytes = min(left, refs * PAGE_SIZE - off);
> +		skb_frag_fill_page_desc(&zf->frags[zf->nr++], &folio->page,
> +					offset, bytes);
> +		if (refs > 1)
> +			folio_put_refs(folio, refs - 1);
> +		left -= bytes;
> +		i += refs;
> +		off = 0;
> +	}
> +	zf->base.data_len += len - left;
> +	return i ?: -EFAULT;
> +}
> +
> +static ssize_t mptcp_zcopy_sendmsg(struct sock *sk, struct msghdr *msg,
> +				   struct ubuf_info *ubuf, u32 copy_limit)
> +{
> +	struct iov_iter *iter = &msg->msg_iter;
> +	struct mptcp_sock *msk = mptcp_sk(sk);
> +	int space = sk_stream_wspace(sk);
> +	int nr_pages, overhead, used = 0;
> +	struct mptcp_zcopy_frag *zf;
> +
> +	static_assert(MPTCP_SEND_BURST_SIZE <= U16_MAX);
> +
> +	if (space <= 0)
> +		return -EAGAIN;
> +	copy_limit = min3(copy_limit, (u32)MPTCP_SEND_BURST_SIZE, (u32)space);
> +	copy_limit = min_t(size_t, copy_limit, iov_iter_count(iter));
> +	nr_pages = iov_iter_npages_cap(iter, MAX_SKB_FRAGS, copy_limit);
> +	overhead = struct_size(zf, frags, nr_pages);
> +	/* Even a small SO_SNDBUF must allow one page to make progress. */
> +	space = max(space - overhead, (int)PAGE_SIZE);
> +	nr_pages = min(nr_pages, space >> PAGE_SHIFT);
> +	overhead = struct_size(zf, frags, nr_pages);
> +	if (!sk_wmem_schedule(sk, overhead))
> +		return -ENOMEM;
> +	zf = kzalloc(overhead, GFP_KERNEL_ACCOUNT);
> +	if (!zf)
> +		return -ENOMEM;
> +
> +	while (used < nr_pages && zf->base.data_len < copy_limit) {
> +		int ret;
> +
> +		ret = mptcp_zcopy_get_pages(zf, iter,
> +					    copy_limit - zf->base.data_len,
> +					    nr_pages - used);
> +		if (ret < 0)
> +			break;
> +		used += ret;
> +	}
> +	if (!used) {
> +		kfree(zf);
> +		return -EFAULT;
> +	}
> +
> +	zf->overhead = overhead;
> +	zf->base.data_seq = msk->write_seq;
> +	zf->base.ubuf = ubuf;
> +	net_zcopy_get(ubuf);
> +	sk_mem_charge(sk, overhead);
> +	sk_wmem_queued_add(sk, used * PAGE_SIZE + overhead);
> +	WRITE_ONCE(msk->write_seq, msk->write_seq + zf->base.data_len);
> +	list_add_tail(&zf->base.list, &msk->rtx_queue);
> +	if (!msk->first_pending)
> +		msk->first_pending = &zf->base;
> +	return zf->base.data_len;
> +}
> +
>  static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  {
>  	struct mptcp_sock *msk = mptcp_sk(sk);
> +	struct ubuf_info *ubuf = NULL;
> +	struct mptcp_data_frag *tail;
>  	struct page_frag *pfrag;
>  	size_t copied = 0;
> +	bool zc = false;
>  	int ret = 0;
>  	long timeo;
>  
>  	/* silently ignore everything else */
>  	msg->msg_flags &= MSG_MORE | MSG_DONTWAIT | MSG_NOSIGNAL |
> -			  MSG_FASTOPEN | MSG_EOR;
> +			  MSG_FASTOPEN | MSG_EOR | MSG_ZEROCOPY;
>  
>  	lock_sock(sk);
>  
>  	mptcp_rps_record_subflows(msk);
>  
> +	if (!sock_flag(sk, SOCK_ZEROCOPY))
> +		msg->msg_flags &= ~MSG_ZEROCOPY;
> +
> +	if ((msg->msg_flags & MSG_ZEROCOPY) && len &&
> +	    user_backed_iter(&msg->msg_iter)) {
> +		tail = list_last_entry_or_null(&msk->rtx_queue,
> +					       struct mptcp_data_frag, list);
> +		ubuf = msg_zerocopy_realloc(sk, len, tail ? tail->ubuf : NULL,
> +					    false);
> +		if (!ubuf) {
> +			ret = -ENOBUFS;
> +			goto do_error;
> +		}
> +		zc = true;
> +	}
> +
>  	if (unlikely(inet_test_bit(DEFER_CONNECT, sk) ||
>  		     msg->msg_flags & MSG_FASTOPEN)) {
>  		int copied_syn = 0;
>  
>  		ret = mptcp_sendmsg_fastopen(sk, msg, len, &copied_syn);
>  		copied += copied_syn;
> +		if (zc && copied_syn)
> +			zc = false;
>  		if (ret == -EINPROGRESS && copied_syn > 0)
>  			goto out;
>  		else if (ret)

[Severity: Medium]
Can this keep extending one ubuf_info long after the earlier sends
have already left the host?

msk->rtx_queue holds every dfrag from snd_una up to write_seq, not
just the pending ones. A dfrag that has been fully pushed to a subflow
stays at the tail of rtx_queue until __mptcp_clean_una() sees the DSS
ack. tail->ubuf is therefore passed to msg_zerocopy_realloc() even
when first_pending is NULL and there is nothing left to coalesce with.

TCP only chains when there is unsent data to append to:

	skb = tcp_write_queue_tail(sk);
	uarg = msg_zerocopy_realloc(sk, size, skb_zcopy(skb),
				    !sockc_err && sockc.dmabuf_id);

tcp_event_new_data_sent() moves transmitted skbs off sk_write_queue,
so in-flight data never extends the uarg.

Here, an application that sends MSG_ZEROCOPY buffers more often than
once per RTT keeps growing the same ubuf. This continues until
msg_zerocopy_realloc() hits the 512 KiB byte_limit or USHRT_MAX - 1
sends. When the head dfrag is acked, the next dfrag still carries the
same ubuf and becomes the tail for the next sendmsg(), so the chain
keeps rolling.

__msg_zerocopy_callback() only runs when the last reference is
dropped. The completion for the first send, and the
mm_unaccount_pinned_pages() for its pages, are held back until the
whole chain is acked. Applications that recycle a fixed ring of
zerocopy buffers would stall on notifications that TCP delivers after
roughly one RTT. The accumulated RLIMIT_MEMLOCK charge could also make
msg_zerocopy_realloc() fail with -ENOBUFS earlier than expected.

The commit message says sharing the ubuf lets consecutive sendmsg()
calls coalesce into the tail subflow skb. That is only possible while
the tail dfrag still has unsent data. Would it be enough to take the
tail from mptcp_pending_tail(sk), so only a dfrag that has not been
fully pushed is reused? Or does this need a stricter check against
the subflow tail skb?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797725557.git.geliang%40kernel.org
