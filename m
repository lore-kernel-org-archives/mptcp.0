Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799441;
	b=mgngiYIraDQUQNe5+m4XxrlYTVC4Un4F6Jx1/Il4lBKXtJDK7DWmRcna6x8HKL1sI1Cc
	 WB9Z4F8MI/pllsNAjvVJQdCkBpkkxzV+wQlYU3VQ8sUq8ALkTWlQlo0om/D+8xzaxhdI9
	 voeQGxDmfxaLxr5R36CDKIzgHEm1C/CrG00hdW68XzqqAPUYAs7an/hBWkgBMxrqVR1kc
	 V+kCZArzNMTIgzK32ij1yy2YMefHbP0b/Iu8nSYrF89qCPIVfHVxanIUEC1l1HCOCXfQe
	 wdx7ixi/1tbESS9xrCW1jJi3dyRmcHSU1IJpVNI3lkT/fd5G2bzQmBLxGXc3lg7Eb+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799441;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QbZnZgXQxnhq7nf1d8DRMBFn+fvu3KHAGYQSjb6JtAc=;
	b=Bpkcab6Ti5GLhTNf8GPS603v/WCkqMK2LeAmdjT6ydHJs67m14Xr/+qtt/S43lkfJbEu
	 XaxEB91pdyj14CT38alwtAA//znjUzVAEysT+Ri/uvV1GNXsekMhDmGXlLU5EtCmYpjl7
	 QtaTUwgwS1ziULvhc7IF3cU8VKeW1hKawE7QCE393MWlTtyYLBOSNo3Jaf3/2ZwjG6CRJ
	 czmF3YV65aunblGfh0dfaAofG25hcE6hgJzceQNG3JhBqJVkgfBqYpnXJfI0/ZVMZ9BWP
	 LS5GfOQ1nCMkI1sCVVPXT/DWn+0LBAf/4P8tnDmoiARZYp+cJIde+vPenamAejfBCQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtVSWHjy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DFD606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtVSWHjy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 406901F0092B
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799441;
	bh=QbZnZgXQxnhq7nf1d8DRMBFn+fvu3KHAGYQSjb6JtAc=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=YtVSWHjyDTlZBhCm6jWINk49tkHLl50rriyeXcA+8IUW7DKIpgI7WesTFF2odszXa
	 QO/kgZjUx781t9WEoxxsnJFhkASWbENJMBS0CFsjrt9J0mYw+/0btXxoR+dldaj0Vy
	 quql5BNzhocZiYaAbNFMoFpBdn2+yrdy3ENW6adzXUIKkMKJY9pjXQbPvytBLKzOhE
	 4HDhfsOajaQCu0hD+WXl+7Yk6JdXRqhRJUWgXD+3yNufVbUBRjwnWICzsaN8IHQGtD
	 ACVnkgnD24eGKJw5RvU2ePaGA7Qt29/0EmwoXPLuhJhGIOfaQW8XuDhL6/SbyTd2f0
	 TBuHo4ghtHTBA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v13 05/10] mptcp: add MSG_ZEROCOPY support
Date: Wed,  9 Dec 2026 14:57:03 +0800
Message-ID: <9e42b2ab3e5f10a599bd72f1f408e211142d9f98.1796798997.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796798997.git.tanggeliang@kylinos.cn>
References: <cover.1796798997.git.tanggeliang@kylinos.cn>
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
are pinned by iov_iter_get_pages2() and stored in a newly allocated
mptcp_data_frag with a ubuf_info reference. Subflow skbs take extra
page references and are marked with skb_zcopy_set().

The ubuf_info refcount consists of one caller reference, one per
dfrag in the retransmission queue, and one per subflow skb. The
completion is reported only after all bytes are acked at both MPTCP
and subflow levels. Dfrags with different ubuf instances can not be
coalesced into the same subflow skb.

Each zerocopy dfrag is charged PAGE_SIZE plus overhead to the msk
send budget, and uncharged when the whole dfrag is acked. On the
subflow, a new pure zerocopy frag is charged PAGE_SIZE without
sk_mem_charge(), coalesced slices only add their byte count.

The new helper mptcp_sendmsg_zerocopy_iter() clamps each chunk to
U16_MAX. On 64K-page kernels, one page is split into two dfrags and
uses about twice the send budget.

MSG_ZEROCOPY falls back to copy when MSG_FASTOPEN or DEFER_CONNECT
is used, when PAGE_SIZE > U16_MAX + 1, or when page pinning fails
with -EFAULT before any data is copied. It is ignored if SO_ZEROCOPY
is not set. If a subflow route has no NETIF_F_SG, the data is also
copied: memory is reserved by tcp_wmem_schedule(), and
SKBFL_PURE_ZEROCOPY is not set. In these cases uarg->zerocopy is
cleared, so the notification reports SO_EE_CODE_ZEROCOPY_COPIED.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 Documentation/networking/msg_zerocopy.rst |   8 +-
 net/mptcp/protocol.c                      | 164 ++++++++++++++++++++--
 net/mptcp/protocol.h                      |   1 +
 3 files changed, 156 insertions(+), 17 deletions(-)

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
index 69b6328b4ac2..bffa13c25747 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1204,10 +1204,16 @@ static void dfrag_uncharge(struct sock *sk, int len)
 
 static void dfrag_clear(struct sock *sk, struct mptcp_data_frag *dfrag)
 {
-	int len = dfrag->data_len + dfrag->overhead;
+	int len = (dfrag->ubuf ? PAGE_SIZE : dfrag->data_len) + dfrag->overhead;
 
 	list_del(&dfrag->list);
 	dfrag_uncharge(sk, len);
+	if (dfrag->ubuf) {
+		net_zcopy_put(dfrag->ubuf);
+		put_page(dfrag->page);
+		kfree(dfrag);
+		return;
+	}
 	put_page(dfrag->page);
 }
 
@@ -1252,7 +1258,8 @@ static void __mptcp_clean_una(struct sock *sk)
 		dfrag->data_len -= delta;
 		dfrag->already_sent -= delta;
 
-		dfrag_uncharge(sk, delta);
+		if (!dfrag->ubuf)
+			dfrag_uncharge(sk, delta);
 	}
 
 	/* all retransmitted data acked, recovery completed */
@@ -1326,6 +1333,7 @@ mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag)
 	dfrag->already_sent = 0;
 	dfrag->page = pfrag->page;
 	dfrag->eor = 0;
+	dfrag->ubuf = NULL;
 
 	return dfrag;
 }
@@ -1464,8 +1472,10 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	bool can_coalesce = false;
 	bool reuse_skb = true;
 	struct sk_buff *skb;
+	size_t truesize;
 	size_t copy;
 	int avail;
+	bool zc;
 	int i;
 
 	pr_debug("msk=%p ssk=%p sending dfrag at seq=%llu len=%u already sent=%u\n",
@@ -1512,8 +1522,15 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 			goto alloc_skb;
 		}
 
+		if (skb_zcopy(skb) != dfrag->ubuf) {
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
@@ -1573,26 +1590,42 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
 	copy = min_t(size_t, copy, info->limit - info->sent);
 
-	/* like TCP, allow some progress up to tcp_wmem[0] */
-	avail = tcp_wmem_schedule(ssk, copy);
-	if (avail <= 0) {
-		tcp_remove_empty_skb(ssk);
-		return -ENOMEM;
+	zc = dfrag->ubuf && (ssk->sk_route_caps & NETIF_F_SG);
+	if (!zc) {
+		if (dfrag->ubuf)
+			uarg_to_msgzc(dfrag->ubuf)->zerocopy = 0;
+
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
+
 	skb->len += copy;
 	skb->data_len += copy;
-	skb->truesize += copy;
-	sk_wmem_queued_add(ssk, copy);
-	sk_mem_charge(ssk, copy);
+	truesize = (!can_coalesce && zc) ? PAGE_SIZE : copy;
+	skb->truesize += truesize;
+	sk_wmem_queued_add(ssk, truesize);
+	if (!zc)
+		sk_mem_charge(ssk, copy);
 	WRITE_ONCE(tp->write_seq, tp->write_seq + copy);
 	TCP_SKB_CB(skb)->end_seq += copy;
 	tcp_skb_pcount_set(skb, 0);
@@ -2115,26 +2148,107 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
 	}
 }
 
+static ssize_t mptcp_sendmsg_zerocopy_iter(struct sock *sk, struct msghdr *msg,
+					   struct ubuf_info *ubuf,
+					   u32 copy_limit)
+{
+	struct mptcp_sock *msk = mptcp_sk(sk);
+	struct mptcp_data_frag *dfrag;
+	struct page *pages[1] = {};
+	size_t pg_off = 0;
+	ssize_t pg_len;
+	int truesize;
+
+	pg_len = iov_iter_get_pages2(&msg->msg_iter, pages,
+				     copy_limit, 1, &pg_off);
+	if (pg_len <= 0) {
+		if (pages[0])
+			put_page(pages[0]);
+		return pg_len ?: -EFAULT;
+	}
+
+	if (pg_len > U16_MAX) {
+		iov_iter_revert(&msg->msg_iter, pg_len - U16_MAX);
+		pg_len = U16_MAX;
+	}
+
+	dfrag = kzalloc_obj(*dfrag, GFP_KERNEL_ACCOUNT);
+	if (!dfrag) {
+		iov_iter_revert(&msg->msg_iter, pg_len);
+		put_page(pages[0]);
+		return -ENOMEM;
+	}
+
+	dfrag->data_len = pg_len;
+	dfrag->data_seq = msk->write_seq;
+	dfrag->offset = pg_off;
+	dfrag->page = pages[0];
+	dfrag->ubuf = ubuf;
+	dfrag->overhead = sizeof(struct mptcp_data_frag);
+
+	truesize = PAGE_SIZE + dfrag->overhead;
+	if (!sk_wmem_schedule(sk, truesize)) {
+		kfree(dfrag);
+		iov_iter_revert(&msg->msg_iter, pg_len);
+		put_page(pages[0]);
+		return -ENOMEM;
+	}
+
+	sk_mem_charge(sk, truesize);
+	net_zcopy_get(ubuf);
+	WRITE_ONCE(msk->write_seq, msk->write_seq + pg_len);
+	sk_wmem_queued_add(sk, truesize);
+	list_add_tail(&dfrag->list, &msk->rtx_queue);
+	if (!msk->first_pending)
+		msk->first_pending = dfrag;
+
+	return pg_len;
+}
+
 static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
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
+	if ((msg->msg_flags & MSG_ZEROCOPY) && len) {
+		ubuf = msg_zerocopy_realloc(sk, len, NULL, false);
+		if (!ubuf) {
+			ret = -ENOBUFS;
+			goto do_error;
+		}
+		zc = true;
+	}
+
+	if (zc && PAGE_SIZE > U16_MAX + 1) {
+		uarg_to_msgzc(ubuf)->zerocopy = 0;
+		zc = false;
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
@@ -2169,6 +2283,24 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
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
@@ -2244,6 +2376,8 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 out:
+	if (ubuf)
+		net_zcopy_put(ubuf);
 	release_sock(sk);
 	return copied;
 
@@ -2254,6 +2388,10 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 	copied = sk_stream_error(sk, msg->msg_flags, ret);
+	if (ubuf) {
+		net_zcopy_put_abort(ubuf, true);
+		ubuf = NULL;
+	}
 	goto out;
 }
 
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 7cdd0a7e8296..e06f77d58f2c 100644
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

