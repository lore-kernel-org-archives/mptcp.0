Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725761;
	b=U5j+V5RGmKkVSlhLALhDjDFq8zZU/Ff4TISa6l7I3qcsYkZWQShWvH54U6nK2gF2QUhS
	 +CKzuRLXwcqWYYGdMHcG8+rJRhT+U3b1XIvVin8D1q6Yfebpgf96e8QfCwlAh7OrrSdds
	 70dXor8bxdyzpVjwADk9mtpaNkagjXhXJMnbiGksvnPBrVO6ggEaiJioiTnaRwKTwSis3
	 NDhw2HeWDO7LW5FvjuxcjMo5DVB0hClnVkLBX/zMLabtvI/5hPWRr7PFGpvReZBysDYuH
	 cFquF5TqVL3az4L3kij3kv3Sv6KmCuNpyodafUBS/fxML/UO1uRDo0pwFKuuv4xTyDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725761;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pPq3UgFB11wNXIRBc+PEFm6t71wJlQGM7Dk/wXabndQ=;
	b=5PFCQN6GVID/s+1zCihnXYijZ6/I9Ow9rtRAIm+uHMzM+4ZrlfHfQfHuj8iU3xaNoxAh
	 wrI4cey0Onkir63zIWx456bVZYC3CaBclfVHiIRSk4MTrEEbim0ivOyCcPnmaKCelFKHN
	 rPdtlgfZ8EHbE9gR+xHLs1l4AV3fFj57IpEjIvvcbfPS7SZZ7Nv/5CiO7xfEp96EBKOmo
	 Xxs/P2RZeeansr+kMHlwJv2sVGQ++7HHDFMEXjYeWckYxICO3kDO0Lj3GHJFZ3q+UpMLU
	 tUMiYXS1xuYl641ZjZ1KwwV3l+NpU6Ds3LeLxp8Kjr+We3+bZnopAnsvS1D4AXdOI4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGlk5pnd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318B8606A32F
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGlk5pnd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B50141F000E8
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797725760;
	bh=pPq3UgFB11wNXIRBc+PEFm6t71wJlQGM7Dk/wXabndQ=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=OGlk5pndoKsCMN+uKgsZPhWyKwYnSHfcCt1TnIpcovAl/pZC8XYp5w10ArnziEVZT
	 j+nBizggqxip7OIV0b60wORnF4vj0PK6qaerS7mhegF5hPsN8rwrdsw/v+yYgqu/Bz
	 2JnGBRHyc73Uw2P9T0lu2iDaz2xPHBBhlhDmZfHdUT6R7W+zpjzLxxdDAbFKdbAXfA
	 jCVMTTlNU7dIc2Bc5tEdc2kBoSFD9pdPCL87R4kEdJUyFspM5BLBrbLIiRTNfaZx1b
	 cWnScyKn2F+0xp4+zgMweZAiqQXO4Yn+cMx8eqBUBgNwOLR2cjnKOlZYyQ2HqPjvD7
	 6BmDEwld6JrHw==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH v17 3/6] mptcp: add MSG_ZEROCOPY support
Date: Sun, 20 Dec 2026 08:15:25 +0800
Message-ID: <ad3a46f332986e48a0842c3f1036c620a98202cc.1797725557.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797725557.git.geliang@kernel.org>
References: <cover.1797725557.git.geliang@kernel.org>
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

This patch adds MSG_ZEROCOPY support for MPTCP sockets. User pages
are pinned by iov_iter_get_pages2() and stored in a variable-length
array of skb_frag_t entries in a new struct mptcp_zcopy_frag, which
embeds struct mptcp_data_frag. A single dfrag can span multiple
folios and iovec segments, avoiding a separate allocation and
ubuf_info reference for each page.

Contiguous pages within the same folio are merged into one skb_frag_t
entry, and extra page references are dropped with folio_put_refs().
Each dfrag is limited to MAX_SKB_FRAGS pages, MPTCP_SEND_BURST_SIZE
bytes and the available send buffer space to bound the amount of data
pushed to a single subflow before the scheduler is consulted again.

The ubuf_info refcount consists of one caller reference, one per
dfrag in the retransmission queue and one per subflow skb. Subflow
skbs take extra page references and are marked with skb_zcopy_set().
The completion is reported once all references have been released.
The tail dfrag's ubuf is passed to msg_zerocopy_realloc(), allowing
consecutive sendmsg calls to share one ubuf and coalesce into the
tail subflow skb.

A tail skb is reused only if its ubuf and pure zerocopy state match
the data being appended. Use mptcp_skb_can_coalesce() for zerocopy
dfrags to allow contiguous fragments sharing the same ubuf to be
merged, and retain skb_can_coalesce() for copied data.

Each zerocopy dfrag charges the pages it spans plus its allocation
overhead to the MPTCP send buffer. Only the overhead is charged to
protocol memory since the pages are user-owned. Partial ACKs release
page references and reduce the send buffer charge accordingly. The
remaining charge is returned when the dfrag is freed.

On subflows with NETIF_F_SG, set SKBFL_PURE_ZEROCOPY and account for
the base pages spanned by each new skb frag without charging protocol
memory. Coalesced slices only add their byte count. On subflows
without NETIF_F_SG, use tcp_wmem_schedule() and normal protocol
memory accounting, allowing the data to be copied later in the stack.

Fall back to copying if Fast Open copies data into the SYN or if
page pinning fails before any data has been queued by the current
sendmsg call. Folios of 4 GiB or larger are handled as pinning
failures since their offsets may not fit in skb_frag_t. If data has
already been queued, return a short write instead.

Pass the zerocopy status to net_zcopy_complete() so that a copy
fallback is reported with SO_EE_CODE_ZEROCOPY_COPIED for the entire
completion range, including earlier sends sharing the same ubuf.

Ignore MSG_ZEROCOPY if SO_ZEROCOPY is not enabled or the iterator
is not user-backed. Support for enabling SO_ZEROCOPY on MPTCP
sockets is added in a follow-up patch.

Update the MSG_ZEROCOPY documentation to include MPTCP support.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 Documentation/networking/msg_zerocopy.rst |   8 +-
 net/mptcp/protocol.c                      | 322 ++++++++++++++++++++--
 net/mptcp/protocol.h                      |   1 +
 3 files changed, 311 insertions(+), 20 deletions(-)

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
index 99ac6a61284e..0fab8e1cd5b2 100644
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
@@ -1572,15 +1704,26 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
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
+		if (!skb_zcopy(skb)) {
+			skb_zcopy_set(skb, dfrag->ubuf, NULL);
+			if (zc)
+				skb_shinfo(skb)->flags |= SKBFL_PURE_ZEROCOPY;
+		}
+	} else if (can_coalesce) {
 		skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], copy);
 	} else {
 		get_page(dfrag->page);
@@ -1589,9 +1732,10 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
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
@@ -2113,28 +2257,152 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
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
+static ssize_t mptcp_zcopy_sendmsg(struct sock *sk, struct msghdr *msg,
+				   struct ubuf_info *ubuf, u32 copy_limit)
+{
+	struct iov_iter *iter = &msg->msg_iter;
+	struct mptcp_sock *msk = mptcp_sk(sk);
+	int space = sk_stream_wspace(sk);
+	int nr_pages, overhead, used = 0;
+	struct mptcp_zcopy_frag *zf;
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
+	zf = kzalloc(overhead, GFP_KERNEL_ACCOUNT);
+	if (!zf)
+		return -ENOMEM;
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
+		kfree(zf);
+		return -EFAULT;
+	}
+
+	zf->overhead = overhead;
+	zf->base.data_seq = msk->write_seq;
+	zf->base.ubuf = ubuf;
+	net_zcopy_get(ubuf);
+	sk_mem_charge(sk, overhead);
+	sk_wmem_queued_add(sk, used * PAGE_SIZE + overhead);
+	WRITE_ONCE(msk->write_seq, msk->write_seq + zf->base.data_len);
+	list_add_tail(&zf->base.list, &msk->rtx_queue);
+	if (!msk->first_pending)
+		msk->first_pending = &zf->base;
+	return zf->base.data_len;
+}
+
 static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
+	struct ubuf_info *ubuf = NULL;
+	struct mptcp_data_frag *tail;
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
+	if ((msg->msg_flags & MSG_ZEROCOPY) && len &&
+	    user_backed_iter(&msg->msg_iter)) {
+		tail = list_last_entry_or_null(&msk->rtx_queue,
+					       struct mptcp_data_frag, list);
+		ubuf = msg_zerocopy_realloc(sk, len, tail ? tail->ubuf : NULL,
+					    false);
+		if (!ubuf) {
+			ret = -ENOBUFS;
+			goto do_error;
+		}
+		zc = true;
+	}
+
 	if (unlikely(inet_test_bit(DEFER_CONNECT, sk) ||
 		     msg->msg_flags & MSG_FASTOPEN)) {
 		int copied_syn = 0;
 
 		ret = mptcp_sendmsg_fastopen(sk, msg, len, &copied_syn);
 		copied += copied_syn;
+		if (zc && copied_syn)
+			zc = false;
 		if (ret == -EINPROGRESS && copied_syn > 0)
 			goto out;
 		else if (ret)
@@ -2167,6 +2435,22 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 		if (!copy_limit)
 			goto wait_for_memory;
 
+		if (zc) {
+			ret = mptcp_zcopy_sendmsg(sk, msg, ubuf, copy_limit);
+			if (ret == -EAGAIN || ret == -ENOMEM)
+				goto wait_for_memory;
+			if (ret == -EFAULT) {
+				if (copied)
+					goto do_error;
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
@@ -2242,6 +2526,8 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 out:
+	if (ubuf)
+		net_zcopy_complete(NULL, ubuf, zc);
 	release_sock(sk);
 	return copied;
 
@@ -2252,6 +2538,10 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 	copied = sk_stream_error(sk, msg->msg_flags, ret);
+	if (ubuf) {
+		net_zcopy_put_abort(ubuf, true);
+		ubuf = NULL;
+	}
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

