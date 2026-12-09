Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808880;
	b=R31bfuKl7F6+kyLE46AlI0+pkxjhNu+JJTCwKUy1xwyT0hfODYc7DQBtp2uZ+ukyhXdu
	 RzLCoVtScB0irFKwN80HLLhe7j51LzGaiAbgZsHtngnhFknRYIPVoz7+Ix7qbT+f86aZR
	 OD0Z33h5jtnQ7W0XGYpMAZc7oXtSD4i2fLVXTPNr79iuZpC4IZbDwdHxUSFjVRMEaHUzx
	 ZmRRjaKhJB3s19gW4x1W0yOVnLlgIM1wjVLIEL0yT1HEJ6K0rUV2tjLI+XVPYfTUuh2hW
	 4w55+QDCXEcaTI8b24Nr/pa0tP88EWd0lxuwH7gWj18HoOp43GvciC36WgAVIHfU8/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808880;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aYsr/sPG4Rj3Mh7SWk1horTQjEu2LpW0sFCYhzS6KUI=;
	b=dxqoi7ZZ0Q6i5YvktBBSQQlkl25SFC2dJEU4jS0+ZBsylajmYl0BXzBC7XCNLe6VJ06Q
	 hfaotiGMnDd5K83gMkRfB+HnAMim+9cX8E67IinxRWzMXBA9O13cgH3LDn7lhsC7WNlD1
	 VRcavMi04a+btm1bW6Mu3ZiYjEi8ne60nWNP4bGTXbOPXDZNglS/k0XdB9yspqvmbB8zQ
	 ZvjsDUrpUNDnf75iX85vqHA3ygGstuhG+kCpRTUBRcqsNwFBItKZ4jvXeQ8AIIwVGJLHh
	 W29ESVqz2Jb1fdAY3nYQ9XSRygxvc3DHGgPGqqBI4zngwx397x9JUfQc3ZFqjvAaIkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4SYqQh6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9959606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4SYqQh6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6CF01F0092B
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808880;
	bh=aYsr/sPG4Rj3Mh7SWk1horTQjEu2LpW0sFCYhzS6KUI=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=G4SYqQh6rL7kXAWXMf15ih0g79l4lAjIM1LYpbwv/F6usSCebaB8FOBOk+7f6SC27
	 wZ0sqSNbFflYY1KDqfK2vqgS7AlB658oLPm0S9E5HxdWjgIYj1s+69VFagMHKqt2XU
	 nlFM2W3RW19B6u6V1Sf4kBQcWpAjv87jGI6f91Pr9eJQj0wYStlADxHXeCI4qrC8UX
	 mMINVonTe9W9coY+Tr1mNxUF4oNvw+lKnU6LdUj66/gn1v+eh4CQopl71jTWW6BpZE
	 Z3shKlfzCXgxJdsM1MOxGbhykvglplHGilsdqMDJZEyRWsjPos+BYpu9MHlSCw3UFk
	 VTnFWFFu0Q5Xw==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v14 06/11] mptcp: add MSG_ZEROCOPY support
Date: Wed,  9 Dec 2026 17:34:22 +0800
Message-ID: <e60cea1705960ce608d465ec60340e3e367876a3.1796808587.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796808587.git.tanggeliang@kylinos.cn>
References: <cover.1796808587.git.tanggeliang@kylinos.cn>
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
call. Contiguous pages of the same folio are stored in one newly
allocated mptcp_data_frag with a ubuf_info reference, and the extra
subpage references are dropped with folio_put_refs(). Subflow skbs
take extra page references and are marked with skb_zcopy_set().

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
On the subflow, a new pure zerocopy frag is charged PAGE_SIZE without
sk_mem_charge(), coalesced slices only add their byte count.

MSG_ZEROCOPY falls back to copy when MSG_FASTOPEN or DEFER_CONNECT
is used, or when page pinning fails with -EFAULT before any data is
copied; uarg->zerocopy is cleared so the notification reports
SO_EE_CODE_ZEROCOPY_COPIED. It is ignored if SO_ZEROCOPY is not set.
If a subflow route has no NETIF_F_SG, memory is reserved by
tcp_wmem_schedule() and SKBFL_PURE_ZEROCOPY is not set; the data is
copied later in the stack, which reports the COPIED flag. A tail skb
is not reused when its pure zerocopy state disagrees with the current
NETIF_F_SG, so scheduling and charging stay aligned.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 Documentation/networking/msg_zerocopy.rst |   8 +-
 net/mptcp/protocol.c                      | 191 ++++++++++++++++++++--
 net/mptcp/protocol.h                      |   1 +
 3 files changed, 184 insertions(+), 16 deletions(-)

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
index 5ad14dee5c8e..3f0566d1eb0f 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1207,6 +1207,14 @@ static void dfrag_clear(struct sock *sk, struct mptcp_data_frag *dfrag)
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
@@ -1252,7 +1260,10 @@ static void __mptcp_clean_una(struct sock *sk)
 		dfrag->data_len -= delta;
 		dfrag->already_sent -= delta;
 
-		dfrag_uncharge(sk, delta);
+		if (dfrag->ubuf)
+			sk_wmem_queued_add(sk, -delta);
+		else
+			dfrag_uncharge(sk, delta);
 	}
 
 	/* all retransmitted data acked, recovery completed */
@@ -1326,6 +1337,7 @@ mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag)
 	dfrag->already_sent = 0;
 	dfrag->page = pfrag->page;
 	dfrag->eor = 0;
+	dfrag->ubuf = NULL;
 
 	return dfrag;
 }
@@ -1464,8 +1476,10 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	bool can_coalesce = false;
 	bool reuse_skb = true;
 	struct sk_buff *skb;
+	size_t truesize;
 	size_t copy;
 	int avail;
+	bool zc;
 	int i;
 
 	pr_debug("msk=%p ssk=%p sending dfrag at seq=%llu len=%u already sent=%u\n",
@@ -1497,6 +1511,8 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 		return min_t(u64, msk->snd_nxt - data_seq,
 			     info->limit - info->sent);
 
+	zc = dfrag->ubuf && (ssk->sk_route_caps & NETIF_F_SG);
+
 	skb = tcp_write_queue_tail(ssk);
 	if (skb && copy > skb->len) {
 		/* Limit the write to the size available in the
@@ -1512,8 +1528,16 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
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
+		can_coalesce = __skb_can_coalesce_netmem(skb, i,
+							 page_to_netmem(dfrag->page),
+							 offset);
 		if (!can_coalesce && i >= READ_ONCE(net_hotdata.sysctl_max_skb_frags)) {
 			tcp_mark_push(tp, skb);
 			goto alloc_skb;
@@ -1573,26 +1597,38 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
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
+	truesize = (!can_coalesce && zc) ? PAGE_SIZE : copy;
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
@@ -2115,26 +2151,133 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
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
+		return pg_len ?: -EFAULT;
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
+		tail = mptcp_pending_tail(sk);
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
 
+		if (zc) {
+			uarg_to_msgzc(ubuf)->zerocopy = 0;
+			zc = false;
+		}
+
 		ret = mptcp_sendmsg_fastopen(sk, msg, len, &copied_syn);
 		copied += copied_syn;
 		if (ret == -EINPROGRESS && copied_syn > 0)
@@ -2169,6 +2312,24 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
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
+				uarg_to_msgzc(ubuf)->zerocopy = 0;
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
@@ -2244,6 +2405,8 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 out:
+	if (ubuf)
+		net_zcopy_put(ubuf);
 	release_sock(sk);
 	return copied;
 
@@ -2254,6 +2417,10 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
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

