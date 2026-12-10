Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872878;
	b=gYQVEb6TIQ33kFG4XZuXHckRv80dh6MHGDnVu0U8Sempf2rUllMe2skosFxpVml1MMNw
	 ITsQcR1p3Gg/5JZ0+VuZznNzQ3h1WY7rzRVYGFtp/im5rYoJvIfbqin9wFBtx3Iwop0m6
	 i7m1cIrR17r8ob80rQKhUIvsWZb3/5hNROlpL/CVzFq51F1eISBc4x1FMdjNipXNSC4PU
	 87NxeudZjBrvMdcpfewczkAfjiJL3bR9wk8nlfJktxMKUAVL6anlJBly9rZZjJvdtLjxr
	 MOlA8c1L0mfHT26wNg2iZ2E/rKkVFZG5L6VNFGw3GHxvIHI0YxrSe1VfZJLA7nsjxCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872878;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PB/bOMGXdT3om5rQjSWWE+/DjaA3k6MjEzNG6jyt9Lg=;
	b=EF2wX4NCPI/TX+s66L7lFjKhma6C5NbKsP9h7IXB8JEk/GRdhkjuv6AqVG9gqzca0HD1
	 fl20ITbpJZAMpeRr2Z74GGMfg8iv7/DdD4962uvFG925XKk6j597xiOLzcm8MCdAIK1p8
	 X4DGiRKbgH3abDtTp18OlCf9XpN5B6YnvmbPa3c5ZqEcGy1YYRso2PJd4qRoTlUGYvS/A
	 mrjnaYLu+0IGozY7KewpcbljHun4l7l4GWTnCHv7GN+HzQGbyF5QVJQlYSikI/OtgC77M
	 ynZJPAEgOHw97uhWk1T2gXIRsSXptnBEuiA6Gz0R05W+0Iprajpr4VCozeRpQPqUaJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBfA8zp3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F013F606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBfA8zp3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365911F00A04
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872877;
	bh=PB/bOMGXdT3om5rQjSWWE+/DjaA3k6MjEzNG6jyt9Lg=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=kBfA8zp3zSAxvZVD1EpyMsYUXvcmEk5HBbegA+IX4aX6ci7aadJP9TLPUMG46XbpG
	 ElMSlBwL+kVi/etvmFPvv1YV636bLa5qpSbN9r3q/3W4R04eXWhY13gYUH9NYm/bwx
	 TlcKfqJKlK2gP4RsnpJJa0mee2fdlbldu8XYOGWtmTeeN0b5srQ3fa2D91zqeyAmIe
	 KsAxOGdoecN6kiIP1N5pN5MVSybtXkJvKennK+Ha34Ze8KikdN1nd+kCYqePA0j9Ap
	 4wNDJy3hABJkCzOdJLJe1/RmbqbUEUcXHBL8GfM/4kHdu8hpL4fLe1FxrQ+GhoXS43
	 Zdd72cmpWVv1Q==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v15 05/14] mptcp: widen data frag fields to u32
Date: Thu, 10 Dec 2026 11:20:58 +0800
Message-ID: <d4381278e1a8f105526c2f26f380c49521413e39.1796872674.git.tanggeliang@kylinos.cn>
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

