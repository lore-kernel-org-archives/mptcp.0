Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932338;
	b=xCrk787vgNMGMp/9OV+kdlPLNH+lDr1QmkOC7rSssXQ1+1OEN200GiBpGumUNMhnoZ2w
	 ueqjDRlMKYJfF+h3VF1b140VsQQRG2BiuTIc+ryTdSxixPeb1tlhaFDsOy8+ZEBYrQLVQ
	 EtTWM+o9bVSMlgxkqZA3kE1Ld0n5+LUO97aeiPQtLZ8jcrodTeV8OPXQ4rIxUwvAMO/Z2
	 h61BpiyedIflXcjfOyp8ycdnbNMMTS7nn6xb15IFim7Ax0QVEnVxx1hha1k2ux4V4Bv+L
	 Q4Vjh0gGRQmWM3sq+nMWgtj/V5jQIyPdT4/1lcufQHjeMCyONX5PuJwbC0NPzi8SytQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932338;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AyB5aEghxTXOYdz2eDVVK6IdNktT/YPf11SsHyiL6rM=;
	b=c+3CFbUQVC0syKQ21VgKYrKr0iAOjqAdf34S59Q8eYln+uZ/Nq/vw93geyy5d3JifHjS
	 XXJzmaWbQ6ZEqFq5oD5i5Qn9pSW+0DF0sE3xdHIgD7UdeE6R5CJw13iTZHZYzUioV/svr
	 0ooLdc/GAUXeIJfz8Iigx5uCmweLORKbozRMp2qp7P9DCpWk5BncXwxDZRnPNd74xRHJU
	 q6SE2q8kFF6j8aVDk/1/68g9buWrMRJCKbCGUm9pjyOQcKlAdeNGm1rw83/TA1e0P8eFA
	 gKbSY8QCDXJmFWz/OvB5nzi4hS+c2N5NJVMn3qS4Syh/woV82hDWNW95dayNLdso58Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hk72J5KX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7B0606A337
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 09:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hk72J5KX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA6041F000E7
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 09:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932337;
	bh=AyB5aEghxTXOYdz2eDVVK6IdNktT/YPf11SsHyiL6rM=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Hk72J5KXvIGobqXW8ULDTQOL2PzIbLvxosqxmHIDJb+J4hDpEMpOxsYL60xVT62n1
	 VpZWcGA+TyRqyfUUlcjmYy2AMeMoWwSF58Rm5m9chiJPBdxC0B3eO/FyJEEmNtps0s
	 wgqU7oU2EVR3CYKB57dXNVx/ado1nWl5uz8Q7Qp7kRJ6XY9ptZu6Fz4uLfR9h1DhKN
	 1ZFrpoqVURJMwRU5Phwa25277SMYLZXACuANNBHo3DEzDMIcj8lXjxfxFYydpvieUO
	 fXIYq/BSdhDijveVXS2VcyS9HNE5nhE7vlQh3n/Xhkx56I31HGQKwtCVUbooTFpoRn
	 FtfLTyv4283xg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v19 3/7] mptcp: add msg_zerocopy support
Date: Tue, 22 Dec 2026 17:38:46 +0800
Message-ID: <87756ee67c5c48ee2d4606900fb362f663959b65.1797932095.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797932095.git.geliang@kernel.org>
References: <cover.1797932095.git.geliang@kernel.org>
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

Add MSG_ZEROCOPY support for MPTCP sockets. Pin user pages into a
variable-length skb_frag_t vector in struct mptcp_zcopy_frag, which
embeds mptcp_data_frag. One dfrag spans multiple folios and iovec
segments, needing one allocation and one ubuf reference per burst.
Merge contiguous folio pages into one frag and drop extra references
with folio_put_refs(). Cap each dfrag by MAX_SKB_FRAGS pages,
MPTCP_SEND_BURST_SIZE bytes and the send buffer space.

Allocate the ubuf after the dfrag, before pinning pages. Reuse the
tail ubuf only while data is pending or a subflow tail skb can still
collapse, and the byte count and page owner match. Charge extra
pages of discontiguous iovecs to RLIMIT_MEMLOCK; on pinning failure
abort the reservation and undo the charges. Keep this accounting in
skbuff.c: add msg_zerocopy_charge() and msg_zerocopy_abort(), and
reject reuse on overflow or page owner mismatch in
msg_zerocopy_realloc() for all callers.

The sender, each rtx-queue dfrag and each subflow skb hold a ubuf
reference; report completion once all are released. Reuse a tail
skb only if its ubuf and pure zerocopy state match. Use
mptcp_skb_can_coalesce() for zerocopy frags and skb_can_coalesce()
for copied data.

Charge the dfrag pages and overhead to the send buffer, only the
overhead to protocol memory; allocate with sk->sk_allocation.
Partial ACKs trim the frag vector and release the charges. On SG
subflows set SKBFL_PURE_ZEROCOPY and charge base pages to truesize;
on non-SG subflows use tcp_wmem_schedule() and let the stack copy.

Fall back to copy for Fast Open SYN data, folios of 4 GiB or more,
or pinning failure before anything is queued; return a short write
if data was already queued. Report copied data with a dedicated
SO_EE_CODE_ZEROCOPY_COPIED notification on the error queue, its ID
assigned after the first successful copy, leaving any shared ubuf
untouched. Ignore MSG_ZEROCOPY without SO_ZEROCOPY or for non
user-backed iterators; enabling SO_ZEROCOPY follows in a later
patch.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 include/linux/skbuff.h |   4 +
 net/core/skbuff.c      |  61 +++++-
 net/mptcp/protocol.c   | 414 +++++++++++++++++++++++++++++++++++++++--
 net/mptcp/protocol.h   |   1 +
 4 files changed, 462 insertions(+), 18 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7a14..b795f963d883 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -1769,10 +1769,14 @@ void net_zcopy_register(enum ubuf_info_type type, ubuf_complete_fn fn);
 void net_zcopy_complete(struct sk_buff *skb, struct ubuf_info *uarg,
 			bool zerocopy_success);
 
+size_t msg_zerocopy_charge(const struct iov_iter *iter, struct ubuf_info *ubuf,
+			   unsigned int *old_pages);
 struct ubuf_info *msg_zerocopy_realloc(struct sock *sk, size_t size,
 				       struct ubuf_info *uarg, bool devmem);
 
 void msg_zerocopy_put_abort(struct ubuf_info *uarg, bool have_uref);
+void msg_zerocopy_abort(struct ubuf_info *ubuf, size_t charge,
+			unsigned int old_pages);
 
 struct net_devmem_dmabuf_binding;
 
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 4e55ebcdb38b..b5c3dc6a0041 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -64,6 +64,7 @@
 #include <linux/mpls.h>
 #include <linux/kcov.h>
 #include <linux/iov_iter.h>
+#include <linux/overflow.h>
 #include <linux/crc32.h>
 #include <kunit/visibility.h>
 
@@ -1780,6 +1781,35 @@ static inline struct sk_buff *skb_from_uarg(struct ubuf_info_msgzc *uarg)
 	return container_of((void *)uarg, struct sk_buff, cb);
 }
 
+/* msg_zerocopy_realloc() accounts for two pages beyond the byte count.
+ * Short, discontiguous iovecs can cover more pages than that.
+ */
+size_t msg_zerocopy_charge(const struct iov_iter *iter, struct ubuf_info *ubuf,
+			   unsigned int *old_pages)
+{
+	size_t len = iov_iter_count(iter);
+	int pages;
+
+	/* An append may be exempt from RLIMIT_MEMLOCK even if earlier
+	 * sends on the same ubuf were charged.
+	 */
+	*old_pages = 0;
+	if (ubuf && ubuf->type == UBUF_TYPE_MSG_ZEROCOPY) {
+		struct mmpin *mmp = &uarg_to_msgzc(ubuf)->mmp;
+
+		if (mmp->user)
+			*old_pages = mmp->num_pg;
+	}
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
 struct ubuf_info *msg_zerocopy_realloc(struct sock *sk, size_t size,
 				       struct ubuf_info *uarg, bool devmem)
 {
@@ -1801,8 +1831,10 @@ struct ubuf_info *msg_zerocopy_realloc(struct sock *sk, size_t size,
 		}
 
 		uarg_zc = uarg_to_msgzc(uarg);
-		bytelen = uarg_zc->bytelen + size;
-		if (uarg_zc->len == USHRT_MAX - 1 || bytelen > byte_limit) {
+		if (check_add_overflow(uarg_zc->bytelen, size, &bytelen) ||
+		    uarg_zc->len == USHRT_MAX - 1 || bytelen > byte_limit ||
+		    (uarg_zc->mmp.user &&
+		     uarg_zc->mmp.user != current_user())) {
 			/* TCP can create new skb to attach new uarg */
 			if (sk->sk_type == SOCK_STREAM)
 				goto new_alloc;
@@ -1924,6 +1956,31 @@ void msg_zerocopy_put_abort(struct ubuf_info *uarg, bool have_uref)
 }
 EXPORT_SYMBOL_GPL(msg_zerocopy_put_abort);
 
+/* Undo only the charges added by this append to a shared ubuf. */
+void msg_zerocopy_abort(struct ubuf_info *ubuf, size_t charge,
+			unsigned int old_pages)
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
 static void net_zcopy_unregistered(struct sk_buff *skb, struct ubuf_info *uarg,
 				   bool zerocopy_success)
 {
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 99ac6a61284e..2558493c9873 100644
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
@@ -1450,6 +1507,60 @@ static void mptcp_update_infinite_map(struct mptcp_sock *msk,
 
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
+			size_t head = min_t(size_t, n, PAGE_ALIGN(off) - off);
+
+			/* Like zerocopy_fill_skb_from_iter(), charge only the
+			 * bytes in the first partial page, then full pages.
+			 */
+			skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], n);
+			truesize += pure ? head + PAGE_ALIGN(n - head) : n;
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
@@ -1459,19 +1570,24 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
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
 
@@ -1496,6 +1612,19 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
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
@@ -1511,8 +1640,16 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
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
@@ -1572,15 +1709,30 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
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
@@ -1589,9 +1741,10 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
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
@@ -2113,28 +2266,223 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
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
+static struct ubuf_info *mptcp_zcopy_tail(struct mptcp_sock *msk)
+{
+	struct mptcp_subflow_context *subflow;
+	struct mptcp_data_frag *tail;
+
+	tail = list_last_entry_or_null(&msk->rtx_queue,
+				       struct mptcp_data_frag, list);
+	if (!tail || !tail->ubuf)
+		return NULL;
+	if (msk->first_pending)
+		return tail->ubuf;
+
+	/* TCP may still have the last mapping corked. The dfrag holds the
+	 * ubuf reference after we drop the subflow lock.
+	 */
+	mptcp_for_each_subflow(msk, subflow) {
+		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
+		struct sk_buff *skb;
+		bool slow, reuse;
+
+		if (skb_queue_empty_lockless(&ssk->sk_write_queue))
+			continue;
+
+		slow = lock_sock_fast(ssk);
+		skb = tcp_write_queue_tail(ssk);
+		reuse = skb && skb_zcopy(skb) == tail->ubuf &&
+			mptcp_skb_can_collapse_to(msk->write_seq, skb,
+						  mptcp_get_ext(skb));
+		unlock_sock_fast(ssk, slow);
+		if (reuse)
+			return tail->ubuf;
+	}
+	return NULL;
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
+	unsigned int old_pages;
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
+		struct ubuf_info *prev = mptcp_zcopy_tail(msk);
+
+		charge = msg_zerocopy_charge(iter, prev, &old_pages);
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
+			msg_zerocopy_abort(*ubuf, charge, old_pages);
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
@@ -2167,6 +2515,27 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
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
@@ -2199,6 +2568,8 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 			goto do_error;
 
 		/* data successfully copied into the write queue */
+		if (copy_skb && !copied)
+			mptcp_zcopy_copied(sk, copy_skb);
 		sk_forward_alloc_add(sk, -total_ts);
 		copied += psize;
 		dfrag->data_len += psize;
@@ -2242,6 +2613,15 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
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
 
@@ -2252,6 +2632,8 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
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

