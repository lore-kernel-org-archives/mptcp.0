Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943378;
	b=bqTb30TFnlVmEaIU7j52lNajs8RuhXDjar73ihOh9KcMw7qC3qEBfn1NM19C5pMB64/Q
	 /NLkrnZIMeT8qgdP2fus9tCJQXZp8fVe5S3nLRPyUyeYN8c05yOeZ8apPQ19Npz4sjeUN
	 frw7nt2e5hONdyINarAolaK2O+LyqlfsjZlCd8+yXhG4EMMeOQsVPfFOi68wQdLc8bRWT
	 M1Z7bR3EOZbOYIngogFUd0qoXpUu6XlzztbpqmI/GVfA5g5CHsF+DbK00TD/0ck98icvc
	 MdR8UY4dVQhjtGK1392QOBJIoe4sTsPIFlBLesBG3lHw/7BUszreOn5Nd+1FG1o+fnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943378;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=itXzDmpQlujI++PC1kUgyRjTrZKAsKpwZbRukf/U2Mw=;
	b=mq4wKwdlvZPlPHTmnYRfwqzHvSUZzu9KTFgndkSDLEv6F4DZ1IwlqvGJDl0kAcF/1eRz
	 8jLt9WrAxjzHoQydtTScEQEo8rcKLf9vWU16A5hC5GNUvp6uzgkHHvbMt9zVBrWd4py2V
	 5lZwRKaXbAzVeHM0nycIugk1umQzbrTEsvf759bz3k+PSGGxxvkGeD0EUcAA6ikT6jb8o
	 LnpI9etbNpKSnZPB5N1ygEqpGNsq5MD+/jm3gm1Ayf6PuimCZERgrO0Y+qS3v4FquW6hD
	 jSlDNI6tW8MNZIUVdC/p4oz2mQyhiZyEg4YmQU1F6m8H9L80haZytf3sDDw/QvsbWLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WT3QSgRo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DF6606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 22:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WT3QSgRo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AC841F00A06;
	Thu, 10 Dec 2026 22:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943378;
	bh=itXzDmpQlujI++PC1kUgyRjTrZKAsKpwZbRukf/U2Mw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WT3QSgRosv46wRCGyltCLdz41tc/paZRqOTCR8uWdt6S3nQyEF9rsqDMXoTtvzXN7
	 RK0blInT9cQBX0ilL7UXvjEfgxQhgA2BGv2x47rXojBZelAS1r8BIZ4Zp/XqXVG0Jt
	 Y9KbxSFTkLMHqPCoCGkfrgqb+RDd/WDkOCXOweiCRNjgkevx2eQ0P0VY+LDy9whL1S
	 UcV18INtoAHW3TkkqsgZLlWmmG6FFd3N0s4zLWXOeukDcFLmclC3o3jkcJXIOFWHbn
	 Y8hGTn5f9PzsuRCOQa4SPQevELuPOq3gZfsqvNDGLJNm3/r56FxwxMA52vc/DWOyGe
	 atn4DJGifBDVg==
Subject: Re: [PATCH mptcp-next v14 06/11] mptcp: add MSG_ZEROCOPY support
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Thu, 10 Dec 2026 22:56:17 +0000
Message-ID: <179694337764.3145.17975738121598102998@kernel.org>
In-Reply-To: <e60cea1705960ce608d465ec60340e3e367876a3.1796808587.git.tanggeliang@kylinos.cn>
References: <e60cea1705960ce608d465ec60340e3e367876a3.1796808587.git.tanggeliang@kylinos.cn>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 4 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] A pure-zerocopy subflow skb can end up with skb->truesize much
  smaller than skb->len, and TCP then wraps the unsigned skb->truesize.
- [Medium] mptcp_sendmsg_zerocopy_iter() accepts any iov_iter type.
- [Medium] mptcp: raw GUP errors bypass copy fallback in
  mptcp_sendmsg_zerocopy_iter()
- [Medium] mptcp: mptcp_pending_tail() defeats ubuf reuse and skb
  coalescing in mptcp_sendmsg()
- [Medium] mptcp: failed sendmsg() clears zerocopy flag on reused tail
  ubuf
- [Low] Data race on the shared ubuf's zerocopy flag.

--

mptcp: add MSG_ZEROCOPY support

This patch adds MSG_ZEROCOPY support for MPTCP sockets. User pages are
pinned with iov_iter_get_pages2(), and contiguous pages of the same folio
go into newly allocated mptcp_data_frag entries that each carry a
ubuf_info reference. Subflow skbs built from these dfrags are marked with
skb_zcopy_set(), and only the dfrag overhead is charged to protocol
memory.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 5ad14dee5c8ec..3f0566d1eb0f8 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -1573,26 +1597,38 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,

[ ... ]

>  	if (can_coalesce) {
>  		skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], copy);
>  	} else {
>  		get_page(dfrag->page);
>  		skb_fill_page_desc(skb, i, dfrag->page, offset, copy);
> +
> +		if (dfrag->ubuf && !skb_zcopy(skb)) {
> +			skb_zcopy_set(skb, dfrag->ubuf, NULL);
> +			if (zc)
> +				skb_shinfo(skb)->flags |= SKBFL_PURE_ZEROCOPY;
> +		}
>  	}
>  
> +	zc = skb_zcopy_pure(skb);
> +	truesize = (!can_coalesce && zc) ? PAGE_SIZE : copy;
> +
>  	skb->len += copy;
>  	skb->data_len += copy;
> -	skb->truesize += copy;
> -	sk_wmem_queued_add(ssk, copy);
> -	sk_mem_charge(ssk, copy);
> +	skb->truesize += truesize;
> +	sk_wmem_queued_add(ssk, truesize);
> +	if (!zc)
> +		sk_mem_charge(ssk, copy);

[Severity: High]
Can skb->truesize end up smaller than skb->len here?

mptcp_sendmsg_zerocopy_iter() merges physically contiguous subpages of
one large folio (THP/mTHP or a large page cache folio) into a single
dfrag. That dfrag has dfrag->page set to the folio head and a data_len of
up to MAX_SKB_FRAGS pages.

mptcp_sendmsg_frag() then adds the dfrag as one frag of up to size_goal
bytes (around 64KB), but adds only PAGE_SIZE to truesize.

TCP's own zerocopy path, zerocopy_fill_skb_from_iter() in
net/core/datagram.c, adds PAGE_SIZE for every page-start chunk, so
truesize stays at or above len. The TCP output path relies on that:

net/ipv4/tcp_output.c:tso_fragment() {
    ...
	buff->truesize += nlen;
	skb->truesize -= nlen;
    ...
}

tcp_fragment() does the same thing. tcp_trim_head() subtracts the acked
byte count:

	skb->truesize	   -= delta_truesize;

Take a 64KB skb with a truesize of about 1KB head + 4KB, split at an
initial cwnd of about 14KB. nlen is then about 50KB, and the unsigned
skb->truesize wraps to about 4G. __tcp_transmit_skb() then does:

	refcount_add(skb->truesize, &sk->sk_wmem_alloc);

and that value is a large negative int.

Would this hit refcount_warn_saturate() on the subflow's sk_wmem_alloc,
leaking the subflow socket once the refcount saturates? If it does not
saturate, would it lower sk_wmem_alloc so that later tcp_wfree()
completions drive it to zero too early?

An unprivileged user looks able to reach this once the follow-up patch
"mptcp: handle SO_ZEROCOPY in setsockopt" enables SO_ZEROCOPY. Sending
with MSG_ZEROCOPY from a THP-backed buffer over an SG/TSO capable route
would be enough.

Should a new pure zerocopy frag be charged for each page it covers, as
zerocopy_fill_skb_from_iter() does?

> @@ -2115,26 +2151,133 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
>  	}
>  }
>  
> +static ssize_t mptcp_sendmsg_zerocopy_iter(struct sock *sk, struct msghdr *msg,
> +					   struct ubuf_info *ubuf,
> +					   u32 copy_limit)
> +{

[ ... ]

> +	pg_len = iov_iter_get_pages2(&msg->msg_iter, pages,
> +				     copy_limit, MAX_SKB_FRAGS, &pg_off);

[ ... ]

> +		if (run_pages > 1)
> +			folio_put_refs(folio, run_pages - 1);

[Severity: Medium]
Is it safe to assume here that every page returned by
iov_iter_get_pages2() holds one folio reference?

For ITER_BVEC, __iov_iter_get_pages_alloc() takes no reference on slab
folios:

lib/iov_iter.c:__iov_iter_get_pages_alloc() {
    ...
			if (!folio_test_slab(folio))
				folio_get(folio);
    ...
}

folio_put_refs() has no slab check. Consider an 8KB kmalloc object from
an order>0 kmalloc-8k slab, described by one bvec. run_pages is 2, so
folio_put_refs(slab_folio, 1) would drop the slab folio's only reference.
The folio would then go back to the buddy allocator while slab objects
are still live.

Large kmalloc pages fail differently. iov_iter does take references for
them. But get_page() in mptcp_sendmsg_frag() hits
WARN_ON_ONCE(folio_test_large_kmalloc()) and takes no reference, and
put_page() in dfrag_clear() is a no-op. So the references taken by
iov_iter_get_pages2() leak.

The bvec path seems reachable through io_uring IORING_OP_SEND with
IORING_RECVSEND_FIXED_BUF. io_sendmsg_prep() passes sqe->msg_flags,
including MSG_ZEROCOPY, straight through, and the iter is built from the
registered buffer.

Slab or large kmalloc pages would only show up there for
kernel-registered buffers, for example ublk zero copy request buffers
registered with io_buffer_register_bvec(). I have not confirmed that such
pages actually reach these buffers.

TCP's zerocopy_fill_skb_from_iter() handles bvec pages with a similar
page_ref_sub, but this instance is new code.

Would it make sense to restrict this path to user_backed_iter() and fall
back to copying otherwise?

[ ... ]

>  	if (unlikely(inet_test_bit(DEFER_CONNECT, sk) ||
>  		     msg->msg_flags & MSG_FASTOPEN)) {
>  		int copied_syn = 0;
>  
> +		if (zc) {
> +			uarg_to_msgzc(ubuf)->zerocopy = 0;
> +			zc = false;
> +		}

[Severity: Low]
Can this plain store in mptcp_sendmsg() race with
msg_zerocopy_complete()?

The ubuf usually comes from msg_zerocopy_realloc(sk, len, tail->ubuf,
false), so subflow skbs that are already queued or in flight can share
it.

Those skbs are freed during subflow ACK processing in softirq, under only
the ssk lock, through skb_zcopy_clear() -> msg_zerocopy_complete():

net/core/skbuff.c:msg_zerocopy_complete() {
    ...
	uarg_zc->zerocopy = uarg_zc->zerocopy & success;
    ...
}

The msk socket lock held in mptcp_sendmsg() does not serialize against
this read-modify-write.

Suppose the completion reads zerocopy == 1 before this store and writes 1
back after it. The downgrade is lost, and the final notification would
lack SO_EE_CODE_ZEROCOPY_COPIED even though the data was copied. KCSAN
would likely report this race too.

Only the COPIED hint in the notification is affected. TCP also does a
plain downgrade store on a reused tail uarg.

[ ... ]

> +		if (zc) {
> +			ret = mptcp_sendmsg_zerocopy_iter(sk, msg, ubuf,
> +							  copy_limit);
> +			if (ret == -EAGAIN || ret == -ENOMEM)
> +				goto wait_for_memory;
> +			if (ret == -EFAULT) {
> +				if (copied)
> +					goto do_error;
> +				uarg_to_msgzc(ubuf)->zerocopy = 0;
> +				zc = false;

[Severity: Medium]
Can a pinning failure other than -EFAULT skip the copy fallback here?

iov_iter_get_pages2() hands back the raw error from
get_user_pages_fast() through __iov_iter_get_pages_alloc(). Take a
readable VM_MIXEDMAP mapping whose PTEs have no struct page behind
them, such as a driver mapping filled with vmf_insert_pfn(). There,
follow_pfn_pte() returns -EEXIST and __get_user_pages() passes it up
unchanged. GUP can fail with other codes too, for example -EOVERFLOW.

mptcp_sendmsg() only falls back to copying when
mptcp_sendmsg_zerocopy_iter() returns -EFAULT. Any other negative value
apart from -EAGAIN and -ENOMEM goes straight to do_error. So
sendmsg(MSG_ZEROCOPY) on such a buffer fails with -EEXIST, which is not
an errno sendmsg() callers expect.

The commit message says a pinning failure before any data is copied
falls back to copy, but that only holds for -EFAULT.

zerocopy_fill_skb_from_iter() in net/core/datagram.c turns every
negative return from iov_iter_get_pages2() into -EFAULT. Should
mptcp_sendmsg_zerocopy_iter() do the same, so the fallback covers all
pinning failures?

The same question applies to this store in the -EFAULT copy fallback.

[ ... ]

> @@ -2115,26 +2151,133 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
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
> +	int truesize;
> +
> +	pg_len = iov_iter_get_pages2(&msg->msg_iter, pages,
> +				     copy_limit, MAX_SKB_FRAGS, &pg_off);
> +	if (pg_len <= 0) {
> +		if (pages[0])
> +			put_page(pages[0]);
> +		return pg_len ?: -EFAULT;
> +	}
> +
> +	nr = DIV_ROUND_UP(pg_off + pg_len, PAGE_SIZE);
> +	left = pg_len;
> +	off = pg_off;
> +	i = 0;
> +	while (left) {
> +		folio = page_folio(pages[i]);
> +		head = folio_page(folio, 0);
> +		run_start = i;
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
> +		truesize = chunk + dfrag->overhead;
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
> +	return done ?: -ENOMEM;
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
> +	if ((msg->msg_flags & MSG_ZEROCOPY) && len) {
> +		tail = mptcp_pending_tail(sk);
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
> +		if (zc) {
> +			uarg_to_msgzc(ubuf)->zerocopy = 0;
> +			zc = false;
> +		}
> +
>  		ret = mptcp_sendmsg_fastopen(sk, msg, len, &copied_syn);
>  		copied += copied_syn;
>  		if (ret == -EINPROGRESS && copied_syn > 0)

[Severity: Medium]
If msg_zerocopy_realloc() extended the tail dfrag's ubuf, can a failed
call leave that shared ubuf marked as copied?

When an earlier MSG_ZEROCOPY send still has a pending tail dfrag,
msg_zerocopy_realloc() extends tail->ubuf rather than allocating a new
one. mptcp_sendmsg() then clears uarg_to_msgzc(ubuf)->zerocopy in two
places before this call has queued any data:

- in the MSG_FASTOPEN / DEFER_CONNECT branch
- in the -EFAULT fallback after mptcp_sendmsg_zerocopy_iter()

If the call then fails with copied == 0, we reach do_error and call
net_zcopy_put_abort() here. Examples:

- MSG_FASTOPEN on an established socket, where __mptcp_nmpc_sk()
  returns -EINVAL
- a bad user buffer that also makes do_copy_data_nocache() fail with
  -EFAULT
- -EAGAIN from sk_stream_wait_memory() under MSG_DONTWAIT after the
  fallback

msg_zerocopy_put_abort() rolls back sk->sk_zckey and the uarg len, but
leaves zerocopy at 0. When the earlier send completes,
__msg_zerocopy_callback() reports SO_EE_CODE_ZEROCOPY_COPIED for a
range that really went out zero copy. No byte of the failed call was
ever copied.

Only the COPIED hint is wrong, the data is fine. Could the downgrade be
deferred until the copy path has queued bytes for this call? Or could
the fallback paths avoid modifying a ubuf that earlier sends still
share?

[Severity: Medium]
Does mptcp_pending_tail() return the dfrag this lookup is after?

mptcp_pending_tail() returns NULL whenever msk->first_pending is NULL.
At the end of each mptcp_sendmsg(), __mptcp_push_pending() hands the
queued dfrags to a subflow. __subflow_push_pending() then advances
msk->first_pending with mptcp_send_next(), which becomes NULL once
everything has been pushed. That happens even when the last subflow skb
is still unsent in ssk->sk_write_queue because of MSG_MORE, TCP_CORK,
Nagle, pacing or cwnd.

So in the usual streaming case the next MSG_ZEROCOPY sendmsg() passes
NULL to msg_zerocopy_realloc() and gets a fresh ubuf_info_msgzc. That
brings its own notification skb, pinned page accounting and error queue
entry.

mptcp_sendmsg_frag() then sees skb_zcopy(skb) != dfrag->ubuf on the
subflow tail skb, calls tcp_mark_push() and allocates a new skb. Small
MSG_MORE or corked writes are therefore never coalesced across calls.

That is the opposite of what the commit message describes, where
consecutive sendmsg calls share one ubuf and coalesce into the tail
subflow skb. Nothing leaks, but the reuse path is effectively dead.

TCP takes the ubuf from tcp_write_queue_tail(). Would the last entry of
msk->rtx_queue be the right place to look here? That dfrag still holds
its ubuf reference, and __mptcp_clean_una() cannot free it while
mptcp_sendmsg() owns the msk socket lock. Or would you rather take the
ubuf from the subflow tail skb directly?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796808587.git.tanggeliang%40kylinos.cn
