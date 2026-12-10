Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885194;
	b=M6MxoAigOD+eqebwKoL37z4LNbYqDWFJAeaH88S6BXOoYAcrJhx+rIHrtwGz97EssQq6
	 LPFVh1ZMr+nNByR9Zmab5jA7MHN0DP2NeCDSMi6Lw9GC18ep6Ga7GsjlovaVt2YCRH2zC
	 Si74rP1cNJoS8Cg17Iu/d297bLC5xlHypsZkF7TJBcD6a4OQa+U59+371WcV2aHBZG/md
	 EkDChmbwTLYp6zvxOVI6aqiIX6jMrNM691h+/vB6Bc+kR03pMOuxohza1uIvv/H2+/Gcc
	 l2kHQ51UiaYldqnLNVA8X65zhmzB3xxhGjj4sb9L8P0SpeFpO/gzoc6SRfuhN1CuT4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885194;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GG9+pJvguj8uT+n8VktulcTCqL3GBInPjBDC0JLwQL4=;
	b=j7tArLNc5f9TDo9O77fVXQ0viycLNSaztEsYjL5FMMhtFwgx/BivMfE08pKxbOd2WLnP
	 mnsdlNuA639YMFg1Egc2MbF6a+81t8bm5R9rgt/Zki5lGSel9soj3AO89djnFdJ2FK+Mx
	 qpIF56ON4dGy/2bTX14XQriSWiyssKfwLlF6Vizk0ZbXp2EjsgdIBseEonbrBHakO4U/6
	 DiwAQZEcgQtL3xNdmQ8BKLVmtKqHAGUQyaX0fGc72jLpM75FF/LE6pBDAmHKv5VbRyCf+
	 gdNdvHSLW+69VFoVytcLJ5X2ZZ5WjVeJMBp/IRmSp7GhAaeeCSEV7Mab4QRYHLQAnAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSyEpWLC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799F3606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSyEpWLC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 788EF1F0092B
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885194;
	bh=GG9+pJvguj8uT+n8VktulcTCqL3GBInPjBDC0JLwQL4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=gSyEpWLCHCMfOM/AmZ//CJzbwPROP0eIxjKppH+Iqkp5L8IlHx4d903Eq+AmLA8sl
	 iZihL3APvYRkZNDyR9r+yObe9rsfL2Y6cmeqI1F5KFJy3buFzU9LdrjDGOIgE+Ik1s
	 PiIGcZ0NZIe2OfrFsE4RpJpPKpj7+sdbMhc50EptwIXLVy6jsFTAH/f4xaHEbIIY55
	 LVkd4Wwp9qzp4aU/s2fGXHBB8Z6Jx9bY1a0Bp1Pv7HtEPxSXpUmQZDYa0yuc9DJZBg
	 F7fV/ywgLMWFqRhhimJffhvD1bCLDqjRGK/y8OVFHiMh2E+ppo6JAWgWYwBgZa3Leh
	 Y6VjhgzuPWO1A==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v16 03/12] mptcp: widen data frag fields to u32
Date: Thu, 10 Dec 2026 14:46:17 +0800
Message-ID: <6a31f19980c9a8bf3c7a8a688f393c6985d919a4.1796884991.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796884991.git.tanggeliang@kylinos.cn>
References: <cover.1796884991.git.tanggeliang@kylinos.cn>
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
are u16, so a data frag can not cover more than 64K bytes. The copy
path never hits this limit: the page_frag is at most 32K on 4K-page
kernels and a single page on 64K-page kernels, and the inline dfrag
header keeps the payload below the page size.

The upcoming MSG_ZEROCOPY support stores pinned user pages in data
frags, where a full 64K page exceeds U16_MAX and a folio-relative
offset or a run of contiguous folio pages can be much larger. Widen
the fields to u32 for that, growing the struct from 40 to 48 bytes.

Also widen the limit and sent fields of struct mptcp_sendmsg_info and
the related locals in the retransmit path, and use max_t() for the
signed/unsigned comparison.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 12 ++++++------
 net/mptcp/protocol.h |  6 +++---
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 99ac6a61284e..21c518e3248d 100644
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
@@ -3123,8 +3123,8 @@ static int __mptcp_push_retrans(struct sock *sk, struct mptcp_data_frag *dfrag,
 
 	mptcp_for_each_subflow(msk, subflow) {
 		if (READ_ONCE(subflow->scheduled)) {
-			u16 offset = sent_seq - dfrag->data_seq;
-			u16 copied = 0;
+			u32 offset = sent_seq - dfrag->data_seq;
+			u32 copied = 0;
 
 			mptcp_subflow_set_scheduled(subflow, false);
 
@@ -3161,7 +3161,7 @@ static int __mptcp_push_retrans(struct sock *sk, struct mptcp_data_frag *dfrag,
 				info.sent += ret;
 			}
 			if (copied) {
-				len = max(copied, len);
+				len = max_t(int, copied, len);
 				tcp_push(ssk, 0, info.mss_now, tcp_sk(ssk)->nonagle,
 					 info.size_goal);
 				msk->allow_infinite_fallback = false;
@@ -3213,7 +3213,7 @@ static void __mptcp_retrans(struct sock *sk)
 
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

