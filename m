Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721322;
	b=T9NsPMLA4iAYUM+j4KbPcIol6beQMApcGs9mIqaTORgg0TYiVWC0VLYBal0yUNkKuZJ4
	 lF2fLY2QJSJpS5S3PQEixBbMVVMelUsy6rkH+ehMj4l0eWWzwpItbP1mUn7LZjbO2IRzk
	 F2qMUjMT/gLiDZf7jjHUDY3Ftkq9gVho8N68OcvCd0NNsXGf6pkOj9wrppGIbpMNOYuql
	 uR1UJoBe1yOtRPLUulWtsINFMTNSTxJVezCZatrJ5AXDsFN8ImrMGEUG6C4HCq4CxWiJH
	 1raYHmQUyTul3MvQyYMN1vQqwNUPr3HdcuRKn093JaN8mfF/r9h62Yarao9VYZkBasQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721322;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GyaSg9tQl4cutp/lYT9WQeIr96CciCL06Cf1Sp+HVtA=;
	b=N6WjHWloqPzA8LsLUlRdsPZou93K8tb71R5N7V3Cdrh/wr26I6E7/G55PV/tAWFac8dn
	 +AtSIbd8WHFf2CxZAqX7/tawlxdvMKmgc79H2CVAqYftKHjXN3+owyWN/ER3UMfs1+18/
	 G2WOeebT40G1ENbpmVO7lmFO3w474fivrRUer3hBQzRPbPcx0yrxUb+p/xBuaiEHL0LzS
	 IHZ0mrHRdn88yHbSEk+cLezvIbi/UWoCErtdiAKy3uFO+6OnajD6I1g/yMsQ+vlHNum2a
	 92ysG1I2DkSAyXIXNhRfihU1dboTVKvT/69UHg45nPQ/WmxdkFr4fClpVJnu8W+huVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YBA0pIr/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46003606A31D
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 09:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBA0pIr/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40F9C1F00936
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 09:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721322;
	bh=GyaSg9tQl4cutp/lYT9WQeIr96CciCL06Cf1Sp+HVtA=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=YBA0pIr/Ly2HnU8fpsQrluKhSylrZLeEVHidCe/hkzjfjOheqL2JtJ7aKCZtd1JkO
	 3HvX72iU+p9iFdwvmJPty7NGc9zDeyNNkgupIutIq5Y0A6fieJddoHiDkyUAZ5iW4s
	 An1ErK60JObp+zPfBkNpWCw7KiOzAMlzVervkyAoadFwZtqML+sRDM4eJAZrDpBu8h
	 EcSEofF11h574E6bob+o8ylBwDMZ2MVDWa30cVQHlpnxJDDStXv4CJfIv6YppcQv81
	 BjA140m6nVL9l+7iw3CATiVKaC8/MTa/mb4Di5lMKOu9rLEZIoJx224qbI6NXIHsaX
	 ycPGLd7xI2duQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next 4/4] mptcp: fix out-of-window DSN check
Date: Tue,  8 Dec 2026 17:15:12 +0800
Message-ID: <ac9adea7f5a446f9779f2eb517c6af9b431a9452.1796720923.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796720923.git.tanggeliang@kylinos.cn>
References: <cover.1796720923.git.tanggeliang@kylinos.cn>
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

mptcp_data_queue_ofo() rejects out-of-window skbs with the signed
comparison after64(end_seq, max_seq). A DSN ahead of the window edge by
more than 2^63 wraps the signed comparison and is wrongly accepted into
the out-of-order queue. The check also misses the transient case where
ack_seq overtakes rcv_wnd_sent, leaving max_seq at or behind ack_seq.

Replace it with an unsigned distance comparison against ack_seq:

    !after64(max_seq, ack_seq) || end_seq - ack_seq > max_seq - ack_seq

The distance test catches DSNs arbitrarily far ahead of the window edge,
and !after64(max_seq, ack_seq) covers the case where the window edge sits
at or behind ack_seq, where the unsigned distance would be vacuous. The
MPTCP_MIB_NODSSWINDOW accounting is preserved.

Fixes: fa3fe2b15031 ("mptcp: track window announced to peer")
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 135dacf23325..1e0fceaf7d32 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -316,14 +316,17 @@ static void mptcp_data_queue_ofo(struct mptcp_sock *msk, struct sk_buff *skb)
 	struct rb_node **p, *parent;
 	u64 seq, end_seq, max_seq;
 	struct sk_buff *skb1;
+	u64 ack_seq;
 
 	seq = MPTCP_SKB_CB(skb)->map_seq;
 	end_seq = MPTCP_SKB_CB(skb)->end_seq;
 	max_seq = atomic64_read(&msk->rcv_wnd_sent);
+	ack_seq = READ_ONCE(msk->ack_seq);
 
 	pr_debug("msk=%p seq=%llx limit=%llx empty=%d\n", msk, seq, max_seq,
 		 RB_EMPTY_ROOT(&msk->out_of_order_queue));
-	if (after64(end_seq, max_seq)) {
+	if (!after64(max_seq, ack_seq) ||
+	    end_seq - ack_seq > max_seq - ack_seq) {
 		/* out of window */
 		mptcp_drop(sk, skb);
 		pr_debug("oow by %lld, rcv_wnd_sent %llu\n",
-- 
2.55.0

