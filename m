Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872879;
	b=WvfANLA13fzu9fYFPmf5QLdJXITVDVqaa3t/LqNXYXFNN3fuWvjIlqoZuX5S20sR5jkO
	 spuiYDBo8LE071zz29WRd4d/QI7vz9hVfCgZbqoCmAN2gXQxVi6lkQKeczj4GDISPUchi
	 59HOgTr3dvqB4WGEv98sbLLcroWMio7CrYIfFzhev8AE3PLkX4cmrx1EkmuwhiGi5sZ/C
	 IgxfH/t+hHW1MdilAtweQ7kWuLLe9FiJE9fjNXt6oPf36Qd8xyuS8sFSXyEc0RU8Hf8V6
	 NJoxvhA0rvN2Pi87Mlzwxx0EcAt2M8IFljImFzpKv/4XfLhBeg19ViaMNU7BCn/JhQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872879;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Wc+n15Bogl/Q7WEPYobnPxn4Fd/jNxUHMIkJ1a2sh0w=;
	b=4ISUqHvpogZ9Mp0DH4AZ0QpeIdrfDUASsoxQbwS1Mzpdu38z2nVvDGFFAN8M1Ol40hsc
	 lum4rHAGZ3eL4ZG/jh8kZdjR30w5JRHOX8psgVE/Nw6pL6QRQt1brGjIkfqflcvodzrDh
	 0zN1bd+3n++UWRLmedJ/uf1vM1vykS3UP79GNJwzKQLZZdPx9uyPgtGAKqcNR+qLYq7Hb
	 sst+xQbavuQXR12Qvn3vi/mMCzIQtB3HcHkITdXVM091yfIFXbD26mhcs9oIZoyirPJoK
	 jBThGJ/bABo9DT6XMLYUDMWxHikar9iUmi2Ae8ruajkXrisP4l8qHgZIHqgqXH+1sGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuJA70MP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C103606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuJA70MP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547EF1F00A14
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872879;
	bh=Wc+n15Bogl/Q7WEPYobnPxn4Fd/jNxUHMIkJ1a2sh0w=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=GuJA70MPTObfwrjCl5gKN9PYYRpy9fOOfuf7bELz9+36SqIfuhf4Uq0oUcKuqqSrb
	 rLrS4d/+dxXIyPqYFs9DGXas73BUtpfTQsa9uQw3h56Mi9pSdf5+sSyx6m2wbMoRMD
	 Dmpk3Js2Gk70vgewaH4PZE8+PvqzZSGEdCVaLgXBErVFRLUguX5UU46zUuide51GlQ
	 VooUfaK+lAZPfStZ3PcjJX6iHxeMTFoQ4e7KMNqHbeJUXu7WR3QV3wwM3y5IyQzZc0
	 oSYCWdZt0NZtVl5qqcqwlImrS48gGZBRzDxIrcLQIw9Oy/eJgWaqcyEkMqMjNVXB9j
	 6MvbRm8l2z21A==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v15 06/14] mptcp: add MSG_ZEROCOPY support
Date: Thu, 10 Dec 2026 11:20:59 +0800
Message-ID: <b349c5c4fd4bf4906851056af4150601af995f39.1796872674.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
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
are pinned by iov_iter_get_pages2(), up to MAX_SKB_FRAGS pages per
call, and pinning errors are normalized to -EFAULT to trigger the
copy fallback. Contiguous pages of the same folio are stored in one
newly allocated mptcp_data_frag with a ubuf_info reference, and the
extra subpage references are dropped with folio_put_refs(). Subflow
skbs take extra page references and are marked with skb_zcopy_set().

The ubuf_info refcount consists of one caller reference, one per
dfrag in the retransmission queue, and one per subflow skb. The
completion is reported only after all bytes are acked at both MPTCP
and subflow levels. Dfrags with different ubuf instances can not be
coalesced into the same subflow skb. The tail dfrag's ubuf is passed
to msg_zerocopy_realloc(), so consecutive sendmsg calls can share one
ubuf and coalesce into the tail subflow skb.

Each zerocopy dfrag adds its data length plus overhead to the msk
send budget, and only the overhead is charged to protocol memory,
since the pages are user-owned. Partial acks reduce the send budget,
and the whole amount is released when the dfrag is acked and cleared.
On the subflow, a new pure zerocopy frag is charged for all the base
pages it spans, without sk_mem_charge(), so truesize never falls below
the data length; coalesced slices only add their byte count.

MSG_ZEROCOPY falls back to copy when MSG_FASTOPEN or DEFER_CONNECT
is used, or when page pinning fails before any data is copied.
uarg->zerocopy is cleared only when data was actually copied, so the
notification reports SO_EE_CODE_ZEROCOPY_COPIED and a failed send does
not taint a reused ubuf. It is ignored if SO_ZEROCOPY is not set.
If a subflow route has no NETIF_F_SG, memory is reserved by
tcp_wmem_schedule() and SKBFL_PURE_ZEROCOPY is not set; the data is
copied later in the stack, which reports the COPIED flag. A tail skb
is not reused when its pure zerocopy state disagrees with the current
NETIF_F_SG, so scheduling and charging stay aligned.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 Documentation/networking/msg_zerocopy.rst |   8 +-
 net/mptcp/protocol.c                      | 203 ++++++++++++++++++++--
 net/mptcp/protocol.h                      |   1 +
 3 files changed, 196 insertions(+), 16 deletions(-)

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
index 5ad14dee5c8e..e2f3058ae388 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1180,6 +1180,18 @@ static bool mptcp_skb_can_collapse_to(u64 write_seq,
 	       !mpext->frozen;
 }
 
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
 /* we can append data to the given data frag if:
  * - there is space available in the backing page_frag
  * - the data frag tail matches the current page_frag free offset
@@ -1207,6 +1219,14 @@ static void dfrag_clear(struct sock *sk, struct mptcp_data_frag *dfrag)
 	int len = dfrag->data_len + dfrag->overhead;
 
 	list_del(&dfrag->list);
+	if (dfrag->ubuf) {
+		sk_mem_uncharge(sk, dfrag->overhead);
+		sk_wmem_queued_add(sk, -len);
+		net_zcopy_put(dfrag->ubuf);
+		put_page(dfrag->page);
+		kfree(dfrag);
+		return;
+	}
 	dfrag_uncharge(sk, len);
 	put_page(dfrag->page);
 }
@@ -1252,7 +1272,10 @@ static void __mptcp_clean_una(struct sock *sk)
 		dfrag->data_len -= delta;
 		dfrag->already_sent -= delta;
 
-		dfrag_uncharge(sk, delta);
+		if (dfrag->ubuf)
+			sk_wmem_queued_add(sk, -delta);
+		else
+			dfrag_uncharge(sk, delta);
 	}
 
 	/* all retransmitted data acked, recovery completed */
@@ -1326,6 +1349,7 @@ mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag)
 	dfrag->already_sent = 0;
 	dfrag->page = pfrag->page;
 	dfrag->eor = 0;
+	dfrag->ubuf = NULL;
 
 	return dfrag;
 }
@@ -1464,8 +1488,10 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	bool can_coalesce = false;
 	bool reuse_skb = true;
 	struct sk_buff *skb;
+	size_t truesize;
 	size_t copy;
 	int avail;
+	bool zc;
 	int i;
 
 	pr_debug("msk=%p ssk=%p sending dfrag at seq=%llu len=%u already sent=%u\n",
@@ -1497,6 +1523,8 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 		return min_t(u64, msk->snd_nxt - data_seq,
 			     info->limit - info->sent);
 
+	zc = dfrag->ubuf && (ssk->sk_route_caps & NETIF_F_SG);
+
 	skb = tcp_write_queue_tail(ssk);
 	if (skb && copy > skb->len) {
 		/* Limit the write to the size available in the
@@ -1512,8 +1540,15 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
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
+		can_coalesce = mptcp_skb_can_coalesce(skb, i, dfrag->page,
+						      offset);
 		if (!can_coalesce && i >= READ_ONCE(net_hotdata.sysctl_max_skb_frags)) {
 			tcp_mark_push(tp, skb);
 			goto alloc_skb;
@@ -1573,26 +1608,39 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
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
 
 	if (can_coalesce) {
 		skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], copy);
 	} else {
 		get_page(dfrag->page);
 		skb_fill_page_desc(skb, i, dfrag->page, offset, copy);
+
+		if (dfrag->ubuf && !skb_zcopy(skb)) {
+			skb_zcopy_set(skb, dfrag->ubuf, NULL);
+			if (zc)
+				skb_shinfo(skb)->flags |= SKBFL_PURE_ZEROCOPY;
+		}
 	}
 
+	zc = skb_zcopy_pure(skb);
+	truesize = (zc && !can_coalesce) ?
+		   PAGE_ALIGN(offset_in_page(offset) + copy) : copy;
+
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
@@ -2115,28 +2163,133 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
 	}
 }
 
+static ssize_t mptcp_sendmsg_zerocopy_iter(struct sock *sk, struct msghdr *msg,
+					   struct ubuf_info *ubuf,
+					   u32 copy_limit)
+{
+	struct page *pages[MAX_SKB_FRAGS] = {};
+	struct mptcp_sock *msk = mptcp_sk(sk);
+	size_t pg_off = 0, off, run_off;
+	int i, nr, run_start, run_pages;
+	struct mptcp_data_frag *dfrag;
+	ssize_t pg_len, done = 0;
+	size_t chunk, left, add;
+	struct folio *folio;
+	struct page *head;
+	int truesize;
+
+	pg_len = iov_iter_get_pages2(&msg->msg_iter, pages,
+				     copy_limit, MAX_SKB_FRAGS, &pg_off);
+	if (pg_len <= 0) {
+		if (pages[0])
+			put_page(pages[0]);
+		return -EFAULT;
+	}
+
+	nr = DIV_ROUND_UP(pg_off + pg_len, PAGE_SIZE);
+	left = pg_len;
+	off = pg_off;
+	i = 0;
+	while (left) {
+		folio = page_folio(pages[i]);
+		head = folio_page(folio, 0);
+		run_start = i;
+		run_off = off + (pages[i] - head) * PAGE_SIZE;
+		chunk = min_t(size_t, left, PAGE_SIZE - off);
+		run_pages = 1;
+		left -= chunk;
+		i++;
+		off = 0;
+		while (left && i < nr && pages[i] == pages[i - 1] + 1 &&
+		       page_folio(pages[i]) == folio) {
+			add = min_t(size_t, left, PAGE_SIZE);
+			chunk += add;
+			left -= add;
+			run_pages++;
+			i++;
+		}
+
+		dfrag = kzalloc_obj(*dfrag, GFP_KERNEL_ACCOUNT);
+		if (!dfrag)
+			goto err;
+
+		dfrag->data_len = chunk;
+		dfrag->data_seq = msk->write_seq;
+		dfrag->offset = run_off;
+		dfrag->page = head;
+		dfrag->ubuf = ubuf;
+		dfrag->overhead = sizeof(struct mptcp_data_frag);
+
+		if (!sk_wmem_schedule(sk, dfrag->overhead)) {
+			kfree(dfrag);
+			goto err;
+		}
+
+		if (run_pages > 1)
+			folio_put_refs(folio, run_pages - 1);
+
+		truesize = chunk + dfrag->overhead;
+		sk_mem_charge(sk, dfrag->overhead);
+		net_zcopy_get(ubuf);
+		WRITE_ONCE(msk->write_seq, msk->write_seq + chunk);
+		sk_wmem_queued_add(sk, truesize);
+		list_add_tail(&dfrag->list, &msk->rtx_queue);
+		if (!msk->first_pending)
+			msk->first_pending = dfrag;
+		done += chunk;
+	}
+
+	return done;
+
+err:
+	iov_iter_revert(&msg->msg_iter, pg_len - done);
+	for (; run_start < nr; run_start++)
+		put_page(pages[run_start]);
+	return done ?: -ENOMEM;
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
+	if ((msg->msg_flags & MSG_ZEROCOPY) && len) {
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
@@ -2169,6 +2322,23 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 		if (!copy_limit)
 			goto wait_for_memory;
 
+		if (zc) {
+			ret = mptcp_sendmsg_zerocopy_iter(sk, msg, ubuf,
+							  copy_limit);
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
@@ -2244,6 +2414,11 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 out:
+	if (ubuf) {
+		if (!zc && copied)
+			uarg_to_msgzc(ubuf)->zerocopy = 0;
+		net_zcopy_put(ubuf);
+	}
 	release_sock(sk);
 	return copied;
 
@@ -2254,6 +2429,10 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 	copied = sk_stream_error(sk, msg->msg_flags, ret);
+	if (ubuf) {
+		net_zcopy_put_abort(ubuf, true);
+		ubuf = NULL;
+	}
 	goto out;
 }
 
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 3ba7ab1b1e47..423b8b7b6033 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -287,6 +287,7 @@ struct mptcp_data_frag {
 	u8 eor;			/* currently using 1 bit */
 	u32 already_sent;
 	struct page *page;
+	struct ubuf_info *ubuf;
 };
 
 /* Arbitrary compromise between as low as possible to react timely to subflow
-- 
2.55.0

