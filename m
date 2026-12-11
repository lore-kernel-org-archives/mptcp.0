Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022608;
	b=0LQEQ0TCycQ4l578AITSazSJ6tyqsdpzV16USrvU4yNYPavGuOEJLnlEW1KDGEHF8nDv
	 EwiG/WEtjMW4GlMv4vak5HKKjn6AwOs2hqv4JuSOsMoIhRPGv9eAWMBSKtg1reZ9y4wWB
	 HSY2BfRQD5n+h0yJJSOcb8WYkQK6cmwNOVG1+8mUnnLzXFLMfso/sK5PXQJmHkmJTqgxZ
	 LGT3YAEqmqA0O6L7QlZfs+fzsIsKGgXwyzW/4xumdJ1O36hQzM8fxNvR5Be5B4SdB+vSO
	 +xdRv9k88mhpLo2oB7114nf2ODKimgT7rLkts3ChOjTDK2qtksYahhxYbsYog+VzTaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022608;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=h8CB1UUkXXjirUFu+tLIYwbqzoXdO04vKL408BLOp9U=;
	b=3pry9dWFIDXwLlP9IT5SEmAofX7kFCFUSlcvuZk52d9rXaVK37eDEHYVh1RC0Ss8+JLh
	 ju0vItLRNRH02zIV8ltmqwHmbwxfF8MSiELGXf+I5uSKi7oPkZ9hA9CeKNPXCUH7oMuX8
	 GgTID+DGOEroOhCdbIfeCPD65PLAQQc3ofJSKM0jWiZbIlkpSzKLAqr5/B6DfPkw2ESLk
	 8ayBiZKMfPE3KalyZsJzgpHg0/5w5O7PKqSOUCkspF/yOgnxjN20zr8GN0vv74/Wwxlep
	 AOUakOBp0Iih0pb/UNXet9cD/Ms3Ijl64V6yp9ljsGJD20WwU9oyxgZBX10iecgJ6CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVgQduBE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E96606A325
	for <mptcp@lists.linux.dev>; Fri, 11 Dec 2026 20:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVgQduBE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 600C51F01566;
	Fri, 11 Dec 2026 20:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022608;
	bh=h8CB1UUkXXjirUFu+tLIYwbqzoXdO04vKL408BLOp9U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EVgQduBEjiN9SSazusS/i69AjCxy3CzYovPkrqjatrnzNNJ7pynrf0z6xpDa/gO2m
	 FNwbmOC9VLsEIGc3uoLZ4ZRjSZeKpCToeWpguwB6//qh2ZftjBlFuYTnueGM6KTqtK
	 VEpJXF0PUNzHdw0/IKamwiCw7XfREsDTVXblKYwppp+jeNCtumaX7NkMSxe8wJcNA4
	 v6nIK8ZtpreqSHmF1hcDGky5nR2PbpTY6RqXXAWOcZzswVLxfF6sPCzPG+WRId6mJU
	 WRD+D4L7zLYImZxJHi/kTpItaHkn8D/0ORuWNl0l3lpJ/LboB9tHqwGNZtuREfG6Mb
	 dHPDSScIB+8GQ==
Subject: Re: [PATCH mptcp-next v16 04/12] mptcp: add MSG_ZEROCOPY support
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 11 Dec 2026 20:56:47 +0000
Message-ID: <179702260790.3145.8793758918580550802@kernel.org>
In-Reply-To: <e7bc30074a6f6e27fb7e08c9d383ce09c98f803d.1796884991.git.tanggeliang@kylinos.cn>
References: <e7bc30074a6f6e27fb7e08c9d383ce09c98f803d.1796884991.git.tanggeliang@kylinos.cn>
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

- [Medium] mptcp: large zerocopy dfrags bypass sk_sndbuf and subflow
  burst limits
- [Low] The commit message says two fallbacks always happen, but in the
  code both depend on a condition.

--

mptcp: add MSG_ZEROCOPY support

This commit adds MSG_ZEROCOPY support for MPTCP sockets. User pages are
pinned with iov_iter_get_pages2() and stored in newly allocated
mptcp_data_frag entries that hold a ubuf_info reference. Subflow skbs
take extra page references and are marked with skb_zcopy_set(), and
completion is reported once data is acked at both MPTCP and subflow
level.

> extra subpage references are dropped with folio_put_refs(). Folios
> larger than 4 GiB fall back to copy, since the frag offset can not
> hold them. Subflow skbs take extra page references and are marked
> with skb_zcopy_set().

[ ... ]

> MSG_ZEROCOPY falls back to copy when MSG_FASTOPEN or DEFER_CONNECT
> is used, or when page pinning fails before any data is copied.

[Severity: Low]

Are these two statements accurate? In the code, both fallbacks depend
on a condition.

For the large folio case, mptcp_sendmsg_zerocopy_iter() returns -EFAULT
only when nothing was queued in that call:

net/mptcp/protocol.c:mptcp_sendmsg_zerocopy_iter() {
    ...
        if (folio_size(folio) > U32_MAX) {
            ret = -EFAULT;
            goto err;
        }
    ...
    return done ?: ret;
}

mptcp_sendmsg() then switches to copy only if nothing was queued
earlier in the same sendmsg() call:

net/mptcp/protocol.c:mptcp_sendmsg() {
    ...
            if (ret == -EFAULT) {
                if (copied)
                    goto do_error;
                zc = false;
    ...
}

Suppose the user buffer covers some normal pages followed by a page of
a hugetlb folio of 4 GiB or more (for example 16 GiB hugepages on
powerpc, or arm64 with 64K pages). The first pass queues the normal
pages and returns a positive count. The next pass returns -EFAULT with
copied != 0, so sendmsg() goes to do_error and returns a short write.
The rest of the buffer is not copied.

For the fastopen case, this is the only fallback:

net/mptcp/protocol.c:mptcp_sendmsg() {
    ...
        if (zc && copied_syn)
            zc = false;
    ...
}

If the SYN carries no data, copied_syn is 0 and ret is 0. Two examples
are a blocking MSG_FASTOPEN connect with no TFO cookie, and the
DEFER_CONNECT early return in mptcp_sendmsg_fastopen(). In that case zc
stays true and the rest of the send still uses zerocopy.

The runtime behaviour looks fine in both cases, since a short write on
a mid-send error matches TCP. Could the commit message describe when
the copy fallback actually happens?

[ ... ]

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -2113,28 +2177,139 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
>  	}
>  }
>  
> +static ssize_t mptcp_sendmsg_zerocopy_iter(struct sock *sk, struct msghdr *msg,
> +					   struct ubuf_info *ubuf,
> +					   u32 copy_limit)
> +{
> +	struct page *pages[MAX_SKB_FRAGS] = {};
> +	struct mptcp_sock *msk = mptcp_sk(sk);
> +	size_t pg_off = 0, off, run_off;
> +	int i, nr, run_start, run_pages;
> +	struct mptcp_data_frag *dfrag;
> +	ssize_t pg_len, done = 0;
> +	size_t chunk, left, add;
> +	struct folio *folio;
> +	struct page *head;
> +	int ret = -ENOMEM;
> +	int truesize;
> +
> +	pg_len = iov_iter_get_pages2(&msg->msg_iter, pages,
> +				     copy_limit, MAX_SKB_FRAGS, &pg_off);
> +	if (pg_len <= 0) {
> +		if (pages[0])
> +			put_page(pages[0]);
> +		return -EFAULT;
> +	}
> +
> +	nr = DIV_ROUND_UP(pg_off + pg_len, PAGE_SIZE);
> +	left = pg_len;
> +	off = pg_off;
> +	i = 0;
> +	while (left) {
> +		folio = page_folio(pages[i]);
> +		run_start = i;
> +		if (folio_size(folio) > U32_MAX) {
> +			ret = -EFAULT;
> +			goto err;
> +		}
> +		head = folio_page(folio, 0);
> +		run_off = off + (pages[i] - head) * PAGE_SIZE;
> +		chunk = min_t(size_t, left, PAGE_SIZE - off);
> +		run_pages = 1;
> +		left -= chunk;
> +		i++;
> +		off = 0;
> +		while (left && i < nr && pages[i] == pages[i - 1] + 1 &&
> +		       page_folio(pages[i]) == folio) {
> +			add = min_t(size_t, left, PAGE_SIZE);
> +			chunk += add;
> +			left -= add;
> +			run_pages++;
> +			i++;
> +		}
> +
> +		dfrag = kzalloc_obj(*dfrag, GFP_KERNEL_ACCOUNT);
> +		if (!dfrag)
> +			goto err;
> +
> +		dfrag->data_len = chunk;
> +		dfrag->data_seq = msk->write_seq;
> +		dfrag->offset = run_off;
> +		dfrag->page = head;
> +		dfrag->ubuf = ubuf;
> +		dfrag->overhead = sizeof(struct mptcp_data_frag);
> +
> +		if (!sk_wmem_schedule(sk, dfrag->overhead)) {
> +			kfree(dfrag);
> +			goto err;
> +		}
> +
> +		if (run_pages > 1)
> +			folio_put_refs(folio, run_pages - 1);
> +
> +		truesize = mptcp_dfrag_wmem(dfrag);
> +		sk_mem_charge(sk, dfrag->overhead);
> +		net_zcopy_get(ubuf);
> +		WRITE_ONCE(msk->write_seq, msk->write_seq + chunk);
> +		sk_wmem_queued_add(sk, truesize);
> +		list_add_tail(&dfrag->list, &msk->rtx_queue);
> +		if (!msk->first_pending)
> +			msk->first_pending = dfrag;
> +		done += chunk;
> +	}
> +
> +	return done;
> +
> +err:
> +	iov_iter_revert(&msg->msg_iter, pg_len - done);
> +	for (; run_start < nr; run_start++)
> +		put_page(pages[run_start]);
> +	return done ?: ret;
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
Can a single zerocopy dfrag get much larger than anything the copy
path would queue here?

In the copy path each dfrag is bounded by the backing page_frag. That
means at most PAGE_FRAG_CACHE_MAX_SIZE, which is 32K with 4K pages and
64K with 64K pages.

Here copy_limit comes straight from mptcp_send_limit(). That function
returns UINT_MAX whenever sk_wmem_queued is below sk_sndbuf and
notsent_lowat is at its default. iov_iter_get_pages2() can then pin up
to MAX_SKB_FRAGS pages. When those are contiguous pages of one folio
(THP, hugetlb), the loop in mptcp_sendmsg_zerocopy_iter() puts all of
them into one mptcp_data_frag. The resulting sizes are:

- 68K with 4K pages
- 1088K with 64K pages and the default MAX_SKB_FRAGS of 17
- more with a larger CONFIG_MAX_SKB_FRAGS

The sk_sndbuf check in mptcp_send_limit() only runs before each call.
So the msk can overshoot sk_sndbuf by up to MAX_SKB_FRAGS pages per
sendmsg() iteration.

On the subflow side, __subflow_push_pending() only looks at
msk->snd_burst and sk_stream_memory_free(ssk) after the inner loop has
pushed the entire dfrag:

net/mptcp/protocol.c:__subflow_push_pending() {
    ...
        while (len > 0) {
            ret = mptcp_sendmsg_frag(sk, ssk, dfrag, info);
            ...
        }
        msk->first_pending = mptcp_send_next(sk);

        if (msk->snd_burst <= 0 ||
            !sk_stream_memory_free(ssk) ||
    ...
}

For copy dfrags, tcp_wmem_schedule() in mptcp_sendmsg_frag() still
throttles that inner loop per segment. This patch skips that call when
zc is true.

As a result, one large zerocopy dfrag is pushed in full onto one
subflow before the scheduler can pick another subflow. That is well
beyond MPTCP_SEND_BURST_SIZE and the subflow sk_sndbuf. The
avg_pacing_rate bookkeeping in mptcp_subflow_get_send() also assumes
bursts of roughly MPTCP_SEND_BURST_SIZE.

The same size also hits __mptcp_push_retrans(). It holds
msk->fallback_lock with spin_lock_bh() across the whole
info.sent < info.limit loop over the dfrag. That loop includes the DSS
checksum work when csum_enabled is set. With dfrags around 1M, the
BH-disabled section becomes much longer than it is today.

Would it make sense to cap the bytes pinned per call? For example, cap
them to the remaining sk_sndbuf space and to something like
PAGE_FRAG_CACHE_MAX_SIZE or MPTCP_SEND_BURST_SIZE. Another option is
to split long folio runs into dfrags of bounded size. Or is there a
reason the larger dfrags are fine here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796884991.git.tanggeliang%40kylinos.cn
