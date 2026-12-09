Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808879;
	b=AF9rsDXqOjhHsmOaglkWwuniCUTOUBHo/Q+rp/U46wki+py+PpF6D8XSwmW3Kqalsnqy
	 MpsGKUNRHpTsNFcNEEPmJ9DpaBnmAPMLeS7ulcNLJ6G676vvmY5c/O6OhyJAaKOYItUa0
	 3NXoIcEx+wcuE5ZGOtbNM/Pl9iIcvUET3qQn0alsrrGvG9oKQEIb2cOakKA6IKGxbVp2K
	 8Do6h0GiBEoKQ+v0XKP7tj+1NMslzCCTROffduKxE2na0v5d+O1xyJexcuItYvlWrhGJr
	 VWnUI1lu2gV+NneDWFyWKp7m/wDg7f4PvuHdhRR3GkYiwP4GUbknNylxAtXIe+gExfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808879;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QrHI9Qp4hDJlr4saXlFPk4QvfSTbGYfGzL7NbM0e/t4=;
	b=RBt3i7fVITNmieFZcn8KRdwmJyL2XVAgLvhfP0ZVyiX6vYXxMPb5EKN4GNZkIMLBWC8G
	 5OCvPgwheZ9DSon9hqz6H0BGOairF2atONfpMsUylmubKKy9vjj8TaPjKkuxRXzEQHJnp
	 d6FAEvS8tnuZioEtF5HctKwcYWRGrj37WGzLgyNfOgm1QfwtOPhYVz8vITed1YennMShW
	 geBri+D4SWb99L8EljrAmaoJtp+9ikvbTqo5ZAd+2LShJ0IDV8VpZ3MCIwSlbjCXRHvRL
	 YEO9km2fy5QrH2djzJyqWnY0l6eHmSlOY7tJMiaKj+PoPjbylgdXtsEFpMXtewJ/ffA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9z2GpGx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B39606A32D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9z2GpGx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5C01F00A18
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808879;
	bh=QrHI9Qp4hDJlr4saXlFPk4QvfSTbGYfGzL7NbM0e/t4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=f9z2GpGxnPr1hC6W2/8O1Uav1vaZhJ8lJlPcynwrfqEsts+Xl3Xl/KVg9RkeonKmP
	 y1xApyMKyGp+Uyd3F9viQCuveLPMSEKeiwIpEtBs66taxqVv4Dup8/MWg87N88MuQx
	 cHlrTGrwtOcEO/wlhL1nQ96pkHbczoSZx0rL8Bi2cOQ57X29uqX96NPDyL8ICtUcQN
	 bsW1OOLKFKrlWIn2T1d1bOI/wfGEMkf6/wwna9DCMGtt8mn0w45hb+831lYZURtHQH
	 AB+ZGwF3ZrVR58vtyPdZN+SrsxywQer4yN4k08RnH+2T7xzmciQ5hHPwt1u+00CqUZ
	 JK1cH8PSBz9EQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v14 05/11] mptcp: widen data frag fields to u32
Date: Wed,  9 Dec 2026 17:34:21 +0800
Message-ID: <bfb8328e0f868551211102211523b76a6d87ad0e.1796808587.git.tanggeliang@kylinos.cn>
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

The data_len, offset and already_sent fields of struct mptcp_data_frag
are u16, so a data frag can not cover more than 64K bytes. On 64K-page
kernels a single page already exceeds U16_MAX, and the page_frag offset
can grow up to 512K, so these fields can truncate.

Widen them to u32. The struct size stays 48 bytes. Also widen the limit
and sent fields of struct mptcp_sendmsg_info and the related locals in
the retransmit path, and use max_t() for the signed/unsigned comparison.

This prepares for MSG_ZEROCOPY support, where a data frag can hold a
folio-relative offset larger than 64K.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 12 ++++++------
 net/mptcp/protocol.h |  6 +++---
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 69b6328b4ac2..5ad14dee5c8e 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1333,8 +1333,8 @@ mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag)
 struct mptcp_sendmsg_info {
 	int mss_now;
 	int size_goal;
-	u16 limit;
-	u16 sent;
+	u32 limit;
+	u32 sent;
 	unsigned int flags;
 	bool data_lock_held;
 };
@@ -3125,8 +3125,8 @@ static int __mptcp_push_retrans(struct sock *sk, struct mptcp_data_frag *dfrag,
 
 	mptcp_for_each_subflow(msk, subflow) {
 		if (READ_ONCE(subflow->scheduled)) {
-			u16 offset = sent_seq - dfrag->data_seq;
-			u16 copied = 0;
+			u32 offset = sent_seq - dfrag->data_seq;
+			u32 copied = 0;
 
 			mptcp_subflow_set_scheduled(subflow, false);
 
@@ -3163,7 +3163,7 @@ static int __mptcp_push_retrans(struct sock *sk, struct mptcp_data_frag *dfrag,
 				info.sent += ret;
 			}
 			if (copied) {
-				len = max(copied, len);
+				len = max_t(int, copied, len);
 				tcp_push(ssk, 0, info.mss_now, tcp_sk(ssk)->nonagle,
 					 info.size_goal);
 				msk->allow_infinite_fallback = false;
@@ -3215,7 +3215,7 @@ static void __mptcp_retrans(struct sock *sk)
 
 		retrans_seq += len;
 		msk->bytes_retrans += len;
-		dfrag->already_sent = max_t(u16, dfrag->already_sent,
+		dfrag->already_sent = max_t(u32, dfrag->already_sent,
 					    retrans_seq - dfrag->data_seq);
 
 		/* With csum enabled, retransmission can send new data. */
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 7cdd0a7e8296..3ba7ab1b1e47 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -281,11 +281,11 @@ struct mptcp_pm_addr_entry {
 struct mptcp_data_frag {
 	struct list_head list;
 	u64 data_seq;
-	u16 data_len;
-	u16 offset;
+	u32 data_len;
+	u32 offset;
 	u8 overhead;
 	u8 eor;			/* currently using 1 bit */
-	u16 already_sent;
+	u32 already_sent;
 	struct page *page;
 };
 
-- 
2.55.0

