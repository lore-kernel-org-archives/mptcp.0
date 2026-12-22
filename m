Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953629;
	b=OPOZJg3z2Z0bZSyNk3eS/NB1ttlDdxU1xjDf3ChRmqaXQOCF1fOO8S3aId4KhSNC1bbM
	 E4gi3OddUj6XeUP/e1LBGIhGgr45NZLXXv/EqgvMLEiyRRaTSDb61jJwHppO45muzMnjN
	 Imm8dLIl0vb42RpdyL/WxjRrNwkjGSfjRpNpMtky9EnYYKgW1SyHU8Lwv4DyHl7gbThGk
	 3m3yMH119fhT9bOM6Qa8w5BXeXJIPoiM+cVXHzQUG5+uEaoAlsFEvHyCbovTGlp2dy2vS
	 FCZbMSsMGW591NLfecB8lqgbhfpgoootZSO1AvVjzJHXIpMNd2N0zODAPK3eQcgtm1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953629;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cuN48gx1oUYfrqwwlE/b4D7uR+3zD2lktSeTGvnjHz8=;
	b=Q9NEeMFVpbgPmW2KKym97qgdRpnTmcOPTn9HSNNn6qqsfnU8MyN9Tvd+9IEN0bD8vf/h
	 YbGujn2Bhyz560dmmpbHfRqr5qOKXxHLDX50d21ZBX99vVOaXKGeFm6an8VOOpH7pC8Bz
	 5aj3bglVRBJK/0BiWubRUcuSOwHrfjGXvEVu4QKsC5izuHixgJ4G0ittAVSTGONd8BX5i
	 DGTYFCQW50Iy+Xj+TZCRHMMITN4605d8HXItWfbDKDTzR7VGG18VCBDrPjISXsTjx8EqY
	 3c7pDzfekyTT5khPEi6Na2QpOwY+YDmHB460zhXQ03aJNMLQCIjS9YLNsZ4KoGjc64w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzXDnwR4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A430A606A334
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzXDnwR4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 011B21F000DA;
	Tue, 22 Dec 2026 15:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797953629;
	bh=cuN48gx1oUYfrqwwlE/b4D7uR+3zD2lktSeTGvnjHz8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EzXDnwR4XgW0DtH6uHv8XqtW/NE1i1XKOp2GU1q29W4sp6/PyVVPzCPvLCQi2EI+W
	 sc3jS8pS48DGlRoIh1o5chjrwPckqY6hEpaFKD+MVuNVVzuPlSwK9BHZQCrzk1F84L
	 czU69Zvu/1dZ+9c8NFN/flXiwGqWN1NcwNlkCPI5vmERWGRpdr/64RKUKB70W1ZwP3
	 ty7ZjJpDXJMsuAlWD7s52Yyju9rqrpFGgUXotKc790ysuq5dEFX/kTb2rwNZaGAErK
	 zLVzDQCFy10W2HZpNCYrRcoI2qRe/RLdTnycGbLOr58jb7xCmq04r3F/K/x6zyoxjt
	 BEf9A1g+L8ZxQ==
Subject: Re: [PATCH mptcp-next v18 3/7] mptcp: add msg_zerocopy support
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Tue, 22 Dec 2026 15:33:48 +0000
Message-ID: <179795362858.3131.17050789328204373735@kernel.org>
In-Reply-To: <7b1b56db792a4a7bb333b4b582de03d5f2b23529.1797818330.git.tanggeliang@kylinos.cn>
References: <7b1b56db792a4a7bb333b4b582de03d5f2b23529.1797818330.git.tanggeliang@kylinos.cn>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp: mptcp_pending_tail() defeats ubuf reuse and TSO/GSO
  coalescing
- [Low] mptcp: direct access to private ubuf_info_msgzc accounting fields

--

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -2113,28 +2261,241 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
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
> +/* msg_zerocopy_realloc() accounts for two pages beyond the byte count.
> + * Short, discontiguous iovecs can cover more pages than that.
> + */
> +static size_t mptcp_zcopy_charge(const struct iov_iter *iter)
> +{
> +	size_t len = iov_iter_count(iter);
> +	int pages;
> +
> +	if (!iter_is_iovec(iter))
> +		return len;
> +
> +	pages = iov_iter_npages(iter, INT_MAX);
> +	if (pages > 2)
> +		len = max(len, (size_t)(pages - 2) << PAGE_SHIFT);
> +	return len;
> +}
> +
> +/* An aborted append leaves its byte and page charges on the shared ubuf. */
> +static void mptcp_zcopy_abort(struct ubuf_info *ubuf, size_t charge,
> +			      unsigned int old_pages)
> +{
> +	struct ubuf_info_msgzc *uarg = uarg_to_msgzc(ubuf);
> +
> +	if (uarg->len > 1) {
> +		struct mmpin *mmp = &uarg->mmp;
> +
> +		uarg->bytelen -= charge;

[Severity: Low]
Several new helpers reach into struct ubuf_info_msgzc internals that
so far only net/core/skbuff.c touches: uarg->len, uarg->bytelen and
the mmpin user/num_pg pair.

- mptcp_zcopy_abort() rewrites bytelen, num_pg and mmp->user by hand.
  It then builds a temporary struct mmpin with an extra get_uid() so
  that mm_unaccount_pinned_pages() drops only the newly added pages.
- The prev checks in mptcp_zcopy_sendmsg() read the same fields.
- mptcp_zcopy_charge() bakes in the two-page slack that
  mm_account_pinned_pages() adds on top of the byte count.

As far as I can tell the arithmetic matches the current skbuff.c
code, so this is not broken today. But nothing keeps it in sync with
those details. Suppose msg_zerocopy_realloc() or
mm_account_pinned_pages() changes how it computes the page charge,
tracks the uid or handles aborts. This code would then silently
miscount locked_vm or get the user_struct refcount wrong. None of the
other msg_zerocopy users would notice.

Could the bytelen overflow and uid checks, and the rollback of a
failed append to a shared ubuf, be provided as helpers in
net/core/skbuff.c next to msg_zerocopy_realloc() and
msg_zerocopy_put_abort()? That would keep the accounting in one
place for netdev review. Is there a reason msg_zerocopy_put_abort()
itself can't undo the extra charge when the ubuf was extended rather
than freshly allocated?

> +		if (mmp->user && mmp->num_pg > old_pages) {
> +			struct mmpin extra = *mmp;
> +
> +			extra.num_pg -= old_pages;
> +			if (old_pages)
> +				get_uid(extra.user);
> +			else
> +				mmp->user = NULL;
> +			mmp->num_pg = old_pages;
> +			mm_unaccount_pinned_pages(&extra);
> +		}
> +	}
> +	net_zcopy_put_abort(ubuf, true);
> +}
> +
> +static ssize_t mptcp_zcopy_sendmsg(struct sock *sk, struct msghdr *msg,
> +				   struct ubuf_info **ubuf, u32 copy_limit)
> +{
> +	struct iov_iter *iter = &msg->msg_iter;
> +	struct mptcp_sock *msk = mptcp_sk(sk);
> +	int space = sk_stream_wspace(sk);
> +	int nr_pages, overhead, used = 0;
> +	struct mptcp_zcopy_frag *zf;
> +	unsigned int old_pages = 0;
> +	size_t charge = 0;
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
> +	zf = kzalloc(overhead, sk->sk_allocation);
> +	if (!zf)
> +		return -ENOMEM;
> +
> +	/* Reserve the ID after allocating the dfrag, before pinning pages. */
> +	if (!*ubuf) {
> +		struct mptcp_data_frag *tail = mptcp_pending_tail(sk);
> +		struct ubuf_info *prev = tail ? tail->ubuf : NULL;
> +
> +		charge = mptcp_zcopy_charge(iter);
> +		if (prev) {
> +			struct ubuf_info_msgzc *uarg = uarg_to_msgzc(prev);
> +			struct mmpin *mmp = &uarg->mmp;
> +
> +			if (charge > U32_MAX - uarg->bytelen ||
> +			    (mmp->user && mmp->user != current_user()))
> +				prev = NULL;
> +			else if (mmp->user)
> +				old_pages = mmp->num_pg;
> +		}
> +		*ubuf = msg_zerocopy_realloc(sk, charge, prev, false);
> +		if (!*ubuf) {
> +			kfree(zf);
> +			return -ENOBUFS;
> +		}
> +	}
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
> +		if (charge) {
> +			mptcp_zcopy_abort(*ubuf, charge, old_pages);
> +			*ubuf = NULL;
> +		}
> +		kfree(zf);
> +		return -EFAULT;
> +	}
> +
> +	zf->overhead = overhead;
> +	zf->base.data_seq = msk->write_seq;
> +	zf->base.ubuf = *ubuf;
> +	net_zcopy_get(*ubuf);
> +	sk_mem_charge(sk, overhead);
> +	sk_wmem_queued_add(sk, used * PAGE_SIZE + overhead);
> +	WRITE_ONCE(msk->write_seq, msk->write_seq + zf->base.data_len);
> +	list_add_tail(&zf->base.list, &msk->rtx_queue);
> +	if (!msk->first_pending)
> +		msk->first_pending = &zf->base;
> +	return zf->base.data_len;
> +}
> +
> +/* A copied send has no outstanding page references. Keep its notification
> + * separate so that extending a previous zerocopy range cannot hide COPIED.
> + */
> +static void mptcp_zcopy_copied(struct sock *sk, struct sk_buff *skb)
> +{
> +	struct sock_exterr_skb *serr = SKB_EXT_ERR(skb);
> +
> +	memset(serr, 0, sizeof(*serr));
> +	serr->ee.ee_origin = SO_EE_ORIGIN_ZEROCOPY;
> +	serr->ee.ee_code = SO_EE_CODE_ZEROCOPY_COPIED;
> +	serr->ee.ee_info = atomic_fetch_inc(&sk->sk_zckey);
> +	serr->ee.ee_data = serr->ee.ee_info;
> +}
> +
>  static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  {
>  	struct mptcp_sock *msk = mptcp_sk(sk);
> +	struct sk_buff *copy_skb = NULL;
> +	struct ubuf_info *ubuf = NULL;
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
> +	zc = (msg->msg_flags & MSG_ZEROCOPY) && len &&
> +	     user_backed_iter(&msg->msg_iter);
> +
>  	if (unlikely(inet_test_bit(DEFER_CONNECT, sk) ||
>  		     msg->msg_flags & MSG_FASTOPEN)) {
>  		int copied_syn = 0;
>  
> +		/* Reserve the notification before copying any SYN data. */
> +		if (zc) {
> +			copy_skb = sock_omalloc(sk, 0, GFP_KERNEL);
> +			if (!copy_skb) {
> +				ret = -ENOBUFS;
> +				goto do_error;
> +			}
> +		}
> +
>  		ret = mptcp_sendmsg_fastopen(sk, msg, len, &copied_syn);
>  		copied += copied_syn;
> +		if (copy_skb && copied_syn) {
> +			mptcp_zcopy_copied(sk, copy_skb);
> +			zc = false;
> +		} else if (copy_skb) {
> +			kfree_skb(copy_skb);
> +			copy_skb = NULL;
> +		}
>  		if (ret == -EINPROGRESS && copied_syn > 0)
>  			goto out;
>  		else if (ret)

[Severity: Medium]
The changelog says consecutive sendmsg() calls can share a completion
by reusing the ubuf of the pending tail dfrag. I don't think that
happens in the common streaming case.

At the end of mptcp_sendmsg(), __mptcp_push_pending() hands the queued
dfrags to the subflows and advances msk->first_pending. That normally
drops to NULL whenever a subflow has send buffer space and peer
window. The resulting tail skb can still be sitting unsent in
ssk->sk_write_queue because of autocorking, TCP_CORK, cwnd or pacing.
mptcp_pending_tail() only looks at first_pending, though, and returns
NULL. So on the next MSG_ZEROCOPY call prev is NULL and
msg_zerocopy_realloc() allocates a fresh ubuf_info every time. Each
one comes with its own sock_omalloc(), notification and
mm_account_pinned_pages() update.

It also defeats coalescing. When the new dfrag is pushed,
mptcp_sendmsg_frag() finds skb_zcopy(skb) != dfrag->ubuf on the
still-unsent tail skb, marks it with PSH and allocates a new skb.
With the 10-32 KB writes that msg_zerocopy.rst recommends, each
sendmsg() ends up in its own skb. That breaks TSO/GSO sizing,
TCP_CORK and autocorking for MSG_ZEROCOPY users.

Plain TCP gets this right by looking at
skb_zcopy(tcp_write_queue_tail(sk)). For MPTCP the tail may live on
any subflow, so that doesn't translate directly.

Would it make sense to look at the last dfrag on rtx_queue, and maybe
at whether the subflow tail skb still carries its ubuf, instead of
only at the pending tail? Or was restricting reuse to pending dfrags
deliberate, to avoid delaying completion of data already handed to a
subflow? If so, the skb_zcopy() check in mptcp_sendmsg_frag() can
never merge data from two sendmsg() calls. How do you expect small
MSG_ZEROCOPY writes to perform in that case?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797818330.git.tanggeliang%40kylinos.cn
