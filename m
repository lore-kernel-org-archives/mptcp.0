Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818953;
	b=HBYePIQi78e6axBO1/1Z+j8cEaP8csFBycVW1b3ZDQe4lip1cuJ9R5wE72Z9qEJMS3gs
	 hluj+3vflPMNBYHN5nyAg6v6xP3Vsv8iky8JhFW12NNfwCiYqTrsjced8rrAltt3WTjY1
	 uT1FYJHlQBvLf0QZvlo5z0ct0h2A/AI9gwTpWHLaBQdoJ7porKSPk2l0BaOb/gXOZGiLm
	 t31Xefgxo0hDse+uVIOXhdR8/t75bG4Pra2uLr12d+Lefqnu2BOegS0eIdVpHha8yGx8n
	 YSU2GMGyoL4eZRLpe6CgQN+UiFuATAgEEAVK7WzgeH4OzfstQGXkUjwrR5R/CvdyCyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818953;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9rFYZFMON8raQGnktyAI1+sS6OEEIRGyKvF8Ot548ck=;
	b=YLDO+T0MF236tdnDAqaN4Ohu3QJYRghLRkU5a6mAXYLmsWflCLR9obs0byMs6KK6UutS
	 g52fB1hQ5W6TYPJdBSTCOFLpUvvCeBOzIewEO1Rs0v4m75KENKus9acz5UxpWXO1QNYlG
	 B6wWfi6RcVaeNTPB8Szkw3/5os+IlkrJPDD1fUItDxGAl3ePRWWhwqrSjpYRY3CR56RQv
	 nYf+KeSr6AMbiW+zkpqo3tzGM5z6IcXVV17gmgiCOvvw6GY4NIWUmUeE0IY+v3rEV6Lot
	 xtEz9IuUxWjVb/rJ5tqSQ+nexXdekylHwMmU9jNnnJ8bNxdFcKcVRg1dr/CLjXEy5hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5TRuYCj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D355E606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 02:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5TRuYCj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04C441F000DE
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 02:09:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818953;
	bh=9rFYZFMON8raQGnktyAI1+sS6OEEIRGyKvF8Ot548ck=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Q5TRuYCjRagEyY7bFl4oM3xJ3VqT01hrASBtQwkTctT096JsrTCpKSBQRf98vDueI
	 LriUeosr2fSs9Xa7y0n7ERgVYbQ6GlGh4BTQzpcz5DcIINM2Bf6pHTdRjDAmAPjofh
	 N6/FLJbj3Z5cD0JF9u/o4seCBKzOsKixH2cm9nmahf8ViaRRlmSpymNJ6Z6cp4Z6k7
	 6TWswP0xecAyAPJXCbu5U8/GAS3OYKrTpPgd6QVqt0aP0UCe05pcUEwHjq/wfZAGVE
	 FQvawYOVlbJ6E0Cbtxk15oxn5l0EViUB+BjKCpPK5Or+F9sAiFShwi9C5aOYfKUVcy
	 OLdqWeMQsCSWg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v18 3/7] mptcp: add msg_zerocopy support
Date: Mon, 21 Dec 2026 10:09:01 +0800
Message-ID: <7b1b56db792a4a7bb333b4b582de03d5f2b23529.1797818330.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797818330.git.tanggeliang@kylinos.cn>
References: <cover.1797818330.git.tanggeliang@kylinos.cn>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Geliang Tang <tanggeliang@kylinos.cn>

Add MSG_ZEROCOPY support for MPTCP sockets. Pin user pages with
iov_iter_get_pages2() and store them in a variable-length array of
skb_frag_t entries in a new struct mptcp_zcopy_frag, which embeds
struct mptcp_data_frag. A single dfrag can span multiple folios and
iovec segments, avoiding a separate allocation and ubuf_info
reference for each page.

Merge contiguous pages within the same folio into one skb_frag_t
entry and drop extra page references with folio_put_refs(). Limit
each dfrag to MAX_SKB_FRAGS pages, MPTCP_SEND_BURST_SIZE bytes and
the available send buffer space to bound the amount of data pushed
to a single subflow before the scheduler is consulted again.

Allocate the ubuf_info after allocating the first dfrag and before
pinning user pages. Reuse the ubuf of the pending tail dfrag when
possible, allowing consecutive sendmsg calls to share a completion
without extending the lifetime of already transmitted data.

Account for the number of pages covered by the iterator when
charging RLIMIT_MEMLOCK, since short, discontiguous iovecs can span
more pages than the payload length suggests. If no pages can be
pinned, abort the completion ID reservation and undo the additional
byte and page charges on a shared ubuf.

Each zerocopy dfrag on the retransmission queue holds a ubuf_info
reference. Subflow skbs take additional page references and are
associated with the ubuf through skb_zcopy_set(). Report completion
once all references held by the sender, dfrags and subflow skbs
have been released.

Reuse a tail skb only if its ubuf and pure zerocopy state match
the data being appended. Use mptcp_skb_can_coalesce() for zerocopy
dfrags to allow contiguous fragments sharing the same ubuf to be
merged, and retain skb_can_coalesce() for copied data.

Charge the pages spanned by each zerocopy dfrag and its allocation
overhead to the MPTCP send buffer. Allocate the dfrag with
sk->sk_allocation and charge only its overhead to protocol memory
since the pages are user-owned. Partial ACKs release page references
and reduce the send buffer charge accordingly. Return the remaining
charge when the dfrag is freed.

On subflows with NETIF_F_SG, set SKBFL_PURE_ZEROCOPY and account for
the base pages spanned by each new skb frag without charging protocol
memory. Coalesced slices only add their byte count. On subflows
without NETIF_F_SG, use tcp_wmem_schedule() and normal protocol
memory accounting, allowing the data to be copied later in the stack.

Fall back to copying if Fast Open copies data into the SYN or if
page pinning fails before any data has been queued by the current
sendmsg call. Treat folios of 4 GiB or larger as pinning failures
since their offsets may not fit in skb_frag_t. If data has already
been queued, return a short write instead.

Reserve a separate notification skb for copy fallback and assign
its completion ID only after the first successful copy. Queue the
notification with SO_EE_CODE_ZEROCOPY_COPIED on the socket error
queue. This avoids modifying a shared ubuf while earlier sends are
still in flight and prevents a failed send from rolling back a
completion ID reserved by another writer while the socket lock
was released.

Ignore MSG_ZEROCOPY if SO_ZEROCOPY is not enabled or the iterator
is not user-backed. Support for enabling SO_ZEROCOPY on MPTCP
sockets is added in a follow-up patch.

Update the MSG_ZEROCOPY documentation to include MPTCP support.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 Documentation/networking/msg_zerocopy.rst |   8 +-
 net/mptcp/protocol.c                      | 427 +++++++++++++++++++++-
 net/mptcp/protocol.h                      |   1 +
 3 files changed, 416 insertions(+), 20 deletions(-)

diff --git a/Documentation/networking/msg_zerocopy.rst b/Documentation/networking/msg_zerocopy.rst
index 78fb70e748b7..a06055f1243a 100644
--- a/Documentation/networking/msg_zerocopy.rst
+++ b/Documentation/networking/msg_zerocopy.rst
@@ -7,8 +7,8 @@ Intro
 =====
 
 The MSG_ZEROCOPY flag enables copy avoidance for socket send calls.
-The feature is currently implemented for TCP, UDP and VSOCK (with
-virtio transport) sockets.
+The feature is currently implemented for TCP, MPTCP, UDP and VSOCK
+(with virtio transport) sockets.
 
 
 Opportunity and Caveats
@@ -175,7 +175,7 @@ read_notification() call in the previous snippet. A notification
 is encoded in the standard error format, sock_extended_err.
 
 The level and type fields in the control data are protocol family
-specific, IP_RECVERR or IPV6_RECVERR (for TCP or UDP socket).
+specific, IP_RECVERR or IPV6_RECVERR (for TCP, MPTCP or UDP socket).
 For VSOCK socket, cmsg_level will be SOL_VSOCK and cmsg_type will be
 VSOCK_RECVERR.
 
@@ -238,7 +238,7 @@ Implementation
 Loopback
 --------
 
-For TCP and UDP:
+For TCP, MPTCP and UDP:
 Data sent to local sockets can be queued indefinitely if the receive
 process does not read its socket. Unbound notification latency is not
 acceptable. For this reason all packets generated with MSG_ZEROCOPY
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 99ac6a61284e..64bd11fd4671 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1189,13 +1189,53 @@ static bool mptcp_frag_can_collapse_to(const struct mptcp_sock *msk,
 				       const struct page_frag *pfrag,
 				       const struct mptcp_data_frag *df)
 {
-	return df && !df->eor &&
+	return df && !df->eor && !df->ubuf &&
 		pfrag->page == df->page &&
 		pfrag->size - pfrag->offset > 0 &&
 		pfrag->offset == (df->offset + df->data_len) &&
 		df->data_seq + df->data_len == msk->write_seq;
 }
 
+/* Only zerocopy queue entries have a vector of user-backed skb frags. */
+struct mptcp_zcopy_frag {
+	struct mptcp_data_frag base;
+	unsigned int overhead;
+	u8 first;
+	u8 nr;
+	skb_frag_t frags[];
+};
+
+static struct mptcp_zcopy_frag *mptcp_zcopy_frag(struct mptcp_data_frag *dfrag)
+{
+	return container_of(dfrag, struct mptcp_zcopy_frag, base);
+}
+
+/* Drop acknowledged ranges and return the corresponding send-buffer charge. */
+static int mptcp_zcopy_trim(struct mptcp_zcopy_frag *zf, u32 bytes)
+{
+	int released = 0;
+
+	while (bytes) {
+		skb_frag_t *frag = &zf->frags[zf->first];
+		u32 len = skb_frag_size(frag);
+		u32 off;
+
+		off = offset_in_page(skb_frag_off(frag));
+		if (bytes < len) {
+			released += round_down(off + bytes, PAGE_SIZE);
+			skb_frag_off_add(frag, bytes);
+			skb_frag_size_sub(frag, bytes);
+			break;
+		}
+
+		released += PAGE_ALIGN(off + len);
+		bytes -= len;
+		put_page(skb_frag_page(frag));
+		zf->first++;
+	}
+	return released;
+}
+
 static void dfrag_uncharge(struct sock *sk, int len)
 {
 	sk_mem_uncharge(sk, len);
@@ -1207,6 +1247,16 @@ static void dfrag_clear(struct sock *sk, struct mptcp_data_frag *dfrag)
 	int len = dfrag->data_len + dfrag->overhead;
 
 	list_del(&dfrag->list);
+	if (dfrag->ubuf) {
+		struct mptcp_zcopy_frag *zf = mptcp_zcopy_frag(dfrag);
+		int released = mptcp_zcopy_trim(zf, dfrag->data_len);
+
+		sk_mem_uncharge(sk, zf->overhead);
+		sk_wmem_queued_add(sk, -released - zf->overhead);
+		net_zcopy_put(dfrag->ubuf);
+		kfree(zf);
+		return;
+	}
 	dfrag_uncharge(sk, len);
 	put_page(dfrag->page);
 }
@@ -1248,11 +1298,17 @@ static void __mptcp_clean_una(struct sock *sk)
 		}
 
 		dfrag->data_seq += delta;
-		dfrag->offset += delta;
 		dfrag->data_len -= delta;
 		dfrag->already_sent -= delta;
 
-		dfrag_uncharge(sk, delta);
+		if (dfrag->ubuf) {
+			struct mptcp_zcopy_frag *zf = mptcp_zcopy_frag(dfrag);
+
+			sk_wmem_queued_add(sk, -mptcp_zcopy_trim(zf, delta));
+		} else {
+			dfrag->offset += delta;
+			dfrag_uncharge(sk, delta);
+		}
 	}
 
 	/* all retransmitted data acked, recovery completed */
@@ -1326,6 +1382,7 @@ mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag)
 	dfrag->already_sent = 0;
 	dfrag->page = pfrag->page;
 	dfrag->eor = 0;
+	dfrag->ubuf = NULL;
 
 	return dfrag;
 }
@@ -1450,6 +1507,55 @@ static void mptcp_update_infinite_map(struct mptcp_sock *msk,
 
 #define MPTCP_MAX_GSO_SIZE (GSO_LEGACY_MAX_SIZE - (MAX_TCP_HEADER + 1))
 
+static bool mptcp_skb_can_coalesce(const struct sk_buff *skb, int i,
+				   const struct page *page, int off)
+{
+	if (i) {
+		const skb_frag_t *frag = &skb_shinfo(skb)->frags[i - 1];
+
+		return page_to_netmem(page) == skb_frag_netmem(frag) &&
+		       off == skb_frag_off(frag) + skb_frag_size(frag);
+	}
+	return false;
+}
+
+/* The caller has checked that the first range fits in this skb. */
+static size_t mptcp_zcopy_append(struct sk_buff *skb, const skb_frag_t *src,
+				 u32 skip, size_t *len, bool merge, bool pure)
+{
+	int i = skb_shinfo(skb)->nr_frags;
+	size_t left = *len, truesize = 0;
+
+	for (;;) {
+		size_t n = min_t(size_t, left, skb_frag_size(src) - skip);
+		struct page *page = skb_frag_page(src);
+		u32 off = skb_frag_off(src) + skip;
+
+		if (merge) {
+			skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], n);
+			truesize += n;
+		} else {
+			get_page(page);
+			skb_fill_page_desc_noacc(skb, i++, page, off, n);
+			truesize += pure ? PAGE_ALIGN(offset_in_page(off) + n) :
+					   n;
+		}
+
+		left -= n;
+		if (!left)
+			break;
+		src++;
+		skip = 0;
+		merge = mptcp_skb_can_coalesce(skb, i, skb_frag_page(src),
+					       skb_frag_off(src));
+		if (!merge && i >= READ_ONCE(net_hotdata.sysctl_max_skb_frags))
+			break;
+	}
+
+	*len -= left;
+	return truesize;
+}
+
 static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 			      struct mptcp_data_frag *dfrag,
 			      struct mptcp_sendmsg_info *info)
@@ -1459,19 +1565,24 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	int offset = dfrag->offset + info->sent;
 	struct mptcp_sock *msk = mptcp_sk(sk);
 	struct tcp_sock *tp = tcp_sk(ssk);
+	struct page *page = dfrag->page;
 	bool zero_window_probe = false;
 	struct mptcp_ext *mpext = NULL;
+	const skb_frag_t *src = NULL;
 	bool can_coalesce = false;
 	bool reuse_skb = true;
+	u32 skip = info->sent;
 	struct sk_buff *skb;
+	size_t truesize;
 	size_t copy;
 	int avail;
+	bool zc;
 	int i;
 
 	pr_debug("msk=%p ssk=%p sending dfrag at seq=%llu len=%u already sent=%u\n",
 		 msk, ssk, dfrag->data_seq, dfrag->data_len, info->sent);
 
-	if (WARN_ON_ONCE(info->sent > info->limit ||
+	if (WARN_ON_ONCE(info->sent >= info->limit ||
 			 info->limit > dfrag->data_len))
 		return 0;
 
@@ -1496,6 +1607,19 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 		return min_t(u64, msk->snd_nxt - data_seq,
 			     info->limit - info->sent);
 
+	if (dfrag->ubuf) {
+		struct mptcp_zcopy_frag *zf = mptcp_zcopy_frag(dfrag);
+
+		src = &zf->frags[zf->first];
+		while (skip >= skb_frag_size(src)) {
+			skip -= skb_frag_size(src);
+			src++;
+		}
+		page = skb_frag_page(src);
+		offset = skb_frag_off(src) + skip;
+	}
+	zc = dfrag->ubuf && (ssk->sk_route_caps & NETIF_F_SG);
+
 	skb = tcp_write_queue_tail(ssk);
 	if (skb && copy > skb->len) {
 		/* Limit the write to the size available in the
@@ -1511,8 +1635,16 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 			goto alloc_skb;
 		}
 
+		if (skb_zcopy(skb) != dfrag->ubuf ||
+		    skb_zcopy_pure(skb) != zc) {
+			tcp_mark_push(tp, skb);
+			goto alloc_skb;
+		}
+
 		i = skb_shinfo(skb)->nr_frags;
-		can_coalesce = skb_can_coalesce(skb, i, dfrag->page, offset);
+		can_coalesce = dfrag->ubuf ?
+			mptcp_skb_can_coalesce(skb, i, page, offset) :
+			skb_can_coalesce(skb, i, page, offset);
 		if (!can_coalesce && i >= READ_ONCE(net_hotdata.sysctl_max_skb_frags)) {
 			tcp_mark_push(tp, skb);
 			goto alloc_skb;
@@ -1572,15 +1704,30 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
 	copy = min_t(size_t, copy, info->limit - info->sent);
 
-	/* like TCP, allow some progress up to tcp_wmem[0] */
-	avail = tcp_wmem_schedule(ssk, copy);
-	if (avail <= 0) {
-		tcp_remove_empty_skb(ssk);
-		return -ENOMEM;
+	if (!zc) {
+		/* like TCP, allow some progress up to tcp_wmem[0] */
+		avail = tcp_wmem_schedule(ssk, copy);
+		if (avail <= 0) {
+			tcp_remove_empty_skb(ssk);
+			return -ENOMEM;
+		}
+		copy = avail;
 	}
-	copy = avail;
 
-	if (can_coalesce) {
+	truesize = copy;
+	if (src) {
+		truesize = mptcp_zcopy_append(skb, src, skip, &copy,
+					      can_coalesce, zc);
+		/* Keep the ubuf attached even without SG. On full
+		 * linearization, __pskb_pull_tail() marks the data as
+		 * copied via skb_zcopy_clear(skb, false).
+		 */
+		if (!skb_zcopy(skb)) {
+			skb_zcopy_set(skb, dfrag->ubuf, NULL);
+			if (zc)
+				skb_shinfo(skb)->flags |= SKBFL_PURE_ZEROCOPY;
+		}
+	} else if (can_coalesce) {
 		skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], copy);
 	} else {
 		get_page(dfrag->page);
@@ -1589,9 +1736,10 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
 	skb->len += copy;
 	skb->data_len += copy;
-	skb->truesize += copy;
-	sk_wmem_queued_add(ssk, copy);
-	sk_mem_charge(ssk, copy);
+	skb->truesize += truesize;
+	sk_wmem_queued_add(ssk, truesize);
+	if (!zc)
+		sk_mem_charge(ssk, copy);
 	WRITE_ONCE(tp->write_seq, tp->write_seq + copy);
 	TCP_SKB_CB(skb)->end_seq += copy;
 	tcp_skb_pcount_set(skb, 0);
@@ -2113,28 +2261,241 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
 	}
 }
 
+/* Consume at most one iovec segment. Keep one page reference per
+ * contiguous range within a folio, as TCP does for its skb frags.
+ */
+static int mptcp_zcopy_get_pages(struct mptcp_zcopy_frag *zf,
+				 struct iov_iter *iter, u32 limit,
+				 int max_pages)
+{
+	struct page *pages[MAX_SKB_FRAGS];
+	size_t off, left;
+	ssize_t len;
+	int i = 0;
+	int nr;
+
+	len = iov_iter_get_pages2(iter, pages, limit, max_pages, &off);
+	if (len <= 0)
+		return -EFAULT;
+
+	nr = DIV_ROUND_UP(off + len, PAGE_SIZE);
+	left = len;
+	while (left) {
+		struct folio *folio = page_folio(pages[i]);
+		size_t offset, bytes;
+		int refs = 1;
+
+		if (unlikely(folio_size(folio) > U32_MAX)) {
+			iov_iter_revert(iter, left);
+			release_pages(pages + i, nr - i);
+			break;
+		}
+		while (i + refs < nr &&
+		       page_folio(pages[i + refs]) == folio &&
+		       pages[i + refs] == pages[i + refs - 1] + 1)
+			refs++;
+
+		offset = folio_page_idx(folio, pages[i]) * PAGE_SIZE + off;
+		bytes = min(left, refs * PAGE_SIZE - off);
+		skb_frag_fill_page_desc(&zf->frags[zf->nr++], &folio->page,
+					offset, bytes);
+		if (refs > 1)
+			folio_put_refs(folio, refs - 1);
+		left -= bytes;
+		i += refs;
+		off = 0;
+	}
+	zf->base.data_len += len - left;
+	return i ?: -EFAULT;
+}
+
+/* msg_zerocopy_realloc() accounts for two pages beyond the byte count.
+ * Short, discontiguous iovecs can cover more pages than that.
+ */
+static size_t mptcp_zcopy_charge(const struct iov_iter *iter)
+{
+	size_t len = iov_iter_count(iter);
+	int pages;
+
+	if (!iter_is_iovec(iter))
+		return len;
+
+	pages = iov_iter_npages(iter, INT_MAX);
+	if (pages > 2)
+		len = max(len, (size_t)(pages - 2) << PAGE_SHIFT);
+	return len;
+}
+
+/* An aborted append leaves its byte and page charges on the shared ubuf. */
+static void mptcp_zcopy_abort(struct ubuf_info *ubuf, size_t charge,
+			      unsigned int old_pages)
+{
+	struct ubuf_info_msgzc *uarg = uarg_to_msgzc(ubuf);
+
+	if (uarg->len > 1) {
+		struct mmpin *mmp = &uarg->mmp;
+
+		uarg->bytelen -= charge;
+		if (mmp->user && mmp->num_pg > old_pages) {
+			struct mmpin extra = *mmp;
+
+			extra.num_pg -= old_pages;
+			if (old_pages)
+				get_uid(extra.user);
+			else
+				mmp->user = NULL;
+			mmp->num_pg = old_pages;
+			mm_unaccount_pinned_pages(&extra);
+		}
+	}
+	net_zcopy_put_abort(ubuf, true);
+}
+
+static ssize_t mptcp_zcopy_sendmsg(struct sock *sk, struct msghdr *msg,
+				   struct ubuf_info **ubuf, u32 copy_limit)
+{
+	struct iov_iter *iter = &msg->msg_iter;
+	struct mptcp_sock *msk = mptcp_sk(sk);
+	int space = sk_stream_wspace(sk);
+	int nr_pages, overhead, used = 0;
+	struct mptcp_zcopy_frag *zf;
+	unsigned int old_pages = 0;
+	size_t charge = 0;
+
+	static_assert(MPTCP_SEND_BURST_SIZE <= U16_MAX);
+
+	if (space <= 0)
+		return -EAGAIN;
+	copy_limit = min3(copy_limit, (u32)MPTCP_SEND_BURST_SIZE, (u32)space);
+	copy_limit = min_t(size_t, copy_limit, iov_iter_count(iter));
+	nr_pages = iov_iter_npages_cap(iter, MAX_SKB_FRAGS, copy_limit);
+	overhead = struct_size(zf, frags, nr_pages);
+	/* Even a small SO_SNDBUF must allow one page to make progress. */
+	space = max(space - overhead, (int)PAGE_SIZE);
+	nr_pages = min(nr_pages, space >> PAGE_SHIFT);
+	overhead = struct_size(zf, frags, nr_pages);
+	if (!sk_wmem_schedule(sk, overhead))
+		return -ENOMEM;
+	zf = kzalloc(overhead, sk->sk_allocation);
+	if (!zf)
+		return -ENOMEM;
+
+	/* Reserve the ID after allocating the dfrag, before pinning pages. */
+	if (!*ubuf) {
+		struct mptcp_data_frag *tail = mptcp_pending_tail(sk);
+		struct ubuf_info *prev = tail ? tail->ubuf : NULL;
+
+		charge = mptcp_zcopy_charge(iter);
+		if (prev) {
+			struct ubuf_info_msgzc *uarg = uarg_to_msgzc(prev);
+			struct mmpin *mmp = &uarg->mmp;
+
+			if (charge > U32_MAX - uarg->bytelen ||
+			    (mmp->user && mmp->user != current_user()))
+				prev = NULL;
+			else if (mmp->user)
+				old_pages = mmp->num_pg;
+		}
+		*ubuf = msg_zerocopy_realloc(sk, charge, prev, false);
+		if (!*ubuf) {
+			kfree(zf);
+			return -ENOBUFS;
+		}
+	}
+
+	while (used < nr_pages && zf->base.data_len < copy_limit) {
+		int ret;
+
+		ret = mptcp_zcopy_get_pages(zf, iter,
+					    copy_limit - zf->base.data_len,
+					    nr_pages - used);
+		if (ret < 0)
+			break;
+		used += ret;
+	}
+	if (!used) {
+		if (charge) {
+			mptcp_zcopy_abort(*ubuf, charge, old_pages);
+			*ubuf = NULL;
+		}
+		kfree(zf);
+		return -EFAULT;
+	}
+
+	zf->overhead = overhead;
+	zf->base.data_seq = msk->write_seq;
+	zf->base.ubuf = *ubuf;
+	net_zcopy_get(*ubuf);
+	sk_mem_charge(sk, overhead);
+	sk_wmem_queued_add(sk, used * PAGE_SIZE + overhead);
+	WRITE_ONCE(msk->write_seq, msk->write_seq + zf->base.data_len);
+	list_add_tail(&zf->base.list, &msk->rtx_queue);
+	if (!msk->first_pending)
+		msk->first_pending = &zf->base;
+	return zf->base.data_len;
+}
+
+/* A copied send has no outstanding page references. Keep its notification
+ * separate so that extending a previous zerocopy range cannot hide COPIED.
+ */
+static void mptcp_zcopy_copied(struct sock *sk, struct sk_buff *skb)
+{
+	struct sock_exterr_skb *serr = SKB_EXT_ERR(skb);
+
+	memset(serr, 0, sizeof(*serr));
+	serr->ee.ee_origin = SO_EE_ORIGIN_ZEROCOPY;
+	serr->ee.ee_code = SO_EE_CODE_ZEROCOPY_COPIED;
+	serr->ee.ee_info = atomic_fetch_inc(&sk->sk_zckey);
+	serr->ee.ee_data = serr->ee.ee_info;
+}
+
 static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
+	struct sk_buff *copy_skb = NULL;
+	struct ubuf_info *ubuf = NULL;
 	struct page_frag *pfrag;
 	size_t copied = 0;
+	bool zc = false;
 	int ret = 0;
 	long timeo;
 
 	/* silently ignore everything else */
 	msg->msg_flags &= MSG_MORE | MSG_DONTWAIT | MSG_NOSIGNAL |
-			  MSG_FASTOPEN | MSG_EOR;
+			  MSG_FASTOPEN | MSG_EOR | MSG_ZEROCOPY;
 
 	lock_sock(sk);
 
 	mptcp_rps_record_subflows(msk);
 
+	if (!sock_flag(sk, SOCK_ZEROCOPY))
+		msg->msg_flags &= ~MSG_ZEROCOPY;
+
+	zc = (msg->msg_flags & MSG_ZEROCOPY) && len &&
+	     user_backed_iter(&msg->msg_iter);
+
 	if (unlikely(inet_test_bit(DEFER_CONNECT, sk) ||
 		     msg->msg_flags & MSG_FASTOPEN)) {
 		int copied_syn = 0;
 
+		/* Reserve the notification before copying any SYN data. */
+		if (zc) {
+			copy_skb = sock_omalloc(sk, 0, GFP_KERNEL);
+			if (!copy_skb) {
+				ret = -ENOBUFS;
+				goto do_error;
+			}
+		}
+
 		ret = mptcp_sendmsg_fastopen(sk, msg, len, &copied_syn);
 		copied += copied_syn;
+		if (copy_skb && copied_syn) {
+			mptcp_zcopy_copied(sk, copy_skb);
+			zc = false;
+		} else if (copy_skb) {
+			kfree_skb(copy_skb);
+			copy_skb = NULL;
+		}
 		if (ret == -EINPROGRESS && copied_syn > 0)
 			goto out;
 		else if (ret)
@@ -2167,6 +2528,27 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 		if (!copy_limit)
 			goto wait_for_memory;
 
+		if (zc) {
+			ret = mptcp_zcopy_sendmsg(sk, msg, &ubuf, copy_limit);
+			if (ret == -EAGAIN || ret == -ENOMEM)
+				goto wait_for_memory;
+			if (ret == -EFAULT) {
+				if (copied)
+					goto do_error;
+				copy_skb = sock_omalloc(sk, 0, GFP_KERNEL);
+				if (!copy_skb) {
+					ret = -ENOBUFS;
+					goto do_error;
+				}
+				zc = false;
+			} else if (ret < 0) {
+				goto do_error;
+			} else {
+				copied += ret;
+				continue;
+			}
+		}
+
 		/* reuse tail pfrag, if possible, or carve a new one from the
 		 * page allocator
 		 */
@@ -2199,6 +2581,8 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 			goto do_error;
 
 		/* data successfully copied into the write queue */
+		if (copy_skb && !copied)
+			mptcp_zcopy_copied(sk, copy_skb);
 		sk_forward_alloc_add(sk, -total_ts);
 		copied += psize;
 		dfrag->data_len += psize;
@@ -2242,6 +2626,15 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 out:
+	if (copy_skb) {
+		if (sock_flag(sk, SOCK_DEAD)) {
+			kfree_skb(copy_skb);
+		} else {
+			skb_queue_tail(&sk->sk_error_queue, copy_skb);
+			sk_error_report(sk);
+		}
+	}
+	net_zcopy_put(ubuf);
 	release_sock(sk);
 	return copied;
 
@@ -2252,6 +2645,8 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 	copied = sk_stream_error(sk, msg->msg_flags, ret);
+	kfree_skb(copy_skb);
+	copy_skb = NULL;
 	goto out;
 }
 
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 0c41ebb0e402..021a66945b16 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -287,6 +287,7 @@ struct mptcp_data_frag {
 	u8 eor;			/* currently using 1 bit */
 	u16 already_sent;
 	struct page *page;
+	struct ubuf_info *ubuf;
 };
 
 /* Arbitrary compromise between as low as possible to react timely to subflow
-- 
2.55.0

