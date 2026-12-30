Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798606054;
	b=gc0K/1jmg1U9SIJSlEKTTyjCiMlGLSCrzN3jNvpN0Gzj86WXbWL1CctQh85u8JQHvxcI
	 Tb43rvBy478OAAaVkX3/wMNGzoqZ3b9bDkc3HK/qx1XSOeZCSk0c34cp1Sh/GmytDnqQL
	 ixUAwx2F8w+CC/VRBmnXN77g1ur+trN0yLEuXL+cB9vblu54dlM4+hT2ZgB3TchqfCEjk
	 KmaSylpyyYIqZpQ//aDXaaNWPVlUDw/A8d2LsB139i5lGdUlo8VWPH9j+Di2dA2vdC9h2
	 O+l1nwBvi6syhhRz8paTo50YCt0xZiVUOKRiaeUcIpmziAJLC7AuzqIr8dEwvR2CyMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798606054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1GEXTxCusNAm8IVpTwoDYAQir2e4ONhsCGYMWTX5QQk=;
	b=f1w7QLbBPWGCZ89o4IJG03pVWEwL4VUKYZmRD4hN49Sbqw7FgfCxFnzmkBYnnmV5TtsT
	 84CDhSCj0oXWA0mch0/QChV3kAHLtSKU0eOtdhfCSGpcAQwOWPAesKlVjBwbEa3IoEVWu
	 CuSVTB8XQycHt+sA+rlYSfb+K30SnlleEok37FXFeXpcy2adD86C1LlXxy86Z3JQSBdhK
	 VRBmt7BjcryrQqgWn/YkYv6vRnmF6BlwCiq12S4Eh596QdEPr4eedvYoxOMUohbr5XWOO
	 Z4z/VvV5ZU+yudUKC2oK+Q0ljW63JH+WQRHOf6CiyLljCC4bqo5iDSC5UtCaYKtvhMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6F2TxS5;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCF9606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 04:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DCF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6F2TxS5
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38adaf3b69aso7376266eec.0
        for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 20:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798606053; x=1799210853; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1GEXTxCusNAm8IVpTwoDYAQir2e4ONhsCGYMWTX5QQk=;
        b=Z6F2TxS55xXjIsCm6oMxIQvmuArRiqRZhCg2Mv42z5hjNe4dPXMjANWe2KQNGKVIe8
         T6kQV/jwI6gwvX9x1YOeMg0PmIYWzGXPqVhd6lTixwX0IX0vnDhgHj2ST330O8wFl7dN
         pYwc8Pht2ckNScaD9WpQFb0JHGLQJcMFLJ6POTjPr4L7657Q10n0cDos/1MW9t/o+4A/
         CwYF9PwHv2Sja02PYDQUijXzCgpdJpAFJRqnGav3xqLRwt37CH36jlycejmseqSl31cn
         4jgJOb+nYjJgMPR7lmq9M/LFR2O1db8arsnPjityKlb0gf6Rns0r9WcKqtfwXfIKTthV
         UImA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798606053; x=1799210853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1GEXTxCusNAm8IVpTwoDYAQir2e4ONhsCGYMWTX5QQk=;
        b=KmHE4/HDvdXkmOUO1xJJTXeDaCoXPIRTzVg9JIS3ZZbanMjmq5cC22HzQeBJUhh45m
         8v/fh08p3xXqsKQWseA3Ek0yFW03rQPpDrbW2PP235jX1cMtijm5TwGdxwJcWMJPtDqt
         q3/6R7reBq43Rlt0zd/heEEZUtBQ0JMv8jrFdFfsmZ1yS9ZHPj4/Wf8JSyDHZX3CrATX
         Izy8OMLP3D5qPehxQ3stHGxoJNa/cPi6VvGHyFPFKBYPVvI5doTGOfkZ5MO0k6vLBOUi
         TxZ2Z5YC+OyD2faxrjHXIvbumRdj9JqAiWzLc/VluypAyQzIA/vOotEypHARvMPK5vaG
         jcNw==
X-Gm-Message-State: AB4q+uGdEJMa6heUNjKF7rUHvqiKxYEUWVjL2fz/J4iBWY6Dt1TFK2YN
	kMcGi2h9LtgYR63KkcB3XtsAXXcDE6CbqYbkAZC09B8C28mZ82aF/P2ryFmC4ChGxRI=
X-Gm-Gg: AZFdTZeLlfG7Z7Km/T2olS62i4kydsTr+K+ursrQZVofVeeCgvXGzs/OmTXySmEIX0l
	t/YHDLun/R0wx6X2zNfO03DFICa0gnOAeEJrgqOC9If0kms55+3Yamt+EG4fGDO2EPsrNt7H0u9
	mntUJ2DMyHX6f+gbkIxZThZw0zZbbeuqVm1lVyzMjnxzvs/CVlKu333kEINsLAAuE71CtcKlcuu
	JxkrwNRL934B5RlWXYsaArQB2Vd+yyRmrKJJY7lFLvcGGG6uqFE5YxI7PaEgkb/NX2FJk2c32H/
	YuzSWx83vLR9sVpXOPzzZS+eo+/TEM/bkkWEcxf48TO82yMEtiqO1BxPmzO2Msw18yPptwJvfKh
	VfRlWJKcNkq6yWoTohrSUfcJRTBQz3HBHkR73YyhFGBubwGp+vBFkXriFrR7dQA3qkGuUTbyb1e
	yzAz7yDeEwlVW1R83h1R0zVodz4uNWSEyWOPo7ZYvJw0CM+6YUy7vlY5OMRft7sHdf6+7ThbFsZ
	dVBtp3xW1xC/STCqSGkLWoGcpvUjSna1HBWPnayB6Vt4PkjuYNKvFmwijrMIpteMUCq5PRgS6gI
	NtuM/seUUqPlduEylSwenfF4tFDD3+HXF6sRFRv7wq9i2w==
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id 5a478bee46e88-38b1830dd23mr33775112eec.24.1798606053355;
        Tue, 29 Dec 2026 20:47:33 -0800 (PST)
Received: from localhost ([2605:52c0:1:e99:982a:f6ff:fe2e:6e83])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm80651474eec.3.2026.12.29.20.47.32
        for <mptcp@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:47:33 -0800 (PST)
From: Lin Lei <llleigoing@gmail.com>
To: MPTCP Linux <mptcp@lists.linux.dev>
Subject: [PATCH mptcp-next v2] mptcp: use the MPTCP estimate for subflow rcvbuf growth
Date: Wed, 30 Dec 2026 04:47:31 +0000
Message-ID: <20261230044731.453042-1-llleigoing@gmail.com>
X-Mailer: git-send-email 2.43.0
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

MPTCP measures @copied across all subflows, but tcp_rcvbuf_grow()
subtracts each subflow's own estimate to compute the slow-start delta.

As Sashiko pointed out, the delta can underflow on a subflow with a
larger MTU. If @copied barely exceeds that subflow's estimate, its
window may grow too little. A subflow joining mid-transfer can have
such a low initial estimate that sk_rcvbuf jumps to tcp_rmem[2].

Use the previous MPTCP estimate for every subflow so that both terms
of the subtraction cover the same connection. We already check that
@copied exceeds this estimate before growing the receive buffer.

Fixes: aa251c84636c ("tcp: fix too slow tcp_rcvbuf_grow() action")
Link: https://lore.kernel.org/r/179516297347.3136.13553293180683672285@kernel.org
Suggested-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://lore.kernel.org/r/3d0b3220-0627-4656-9b33-21e9be2c89e8@kernel.org
Signed-off-by: Lin Lei <llleigoing@gmail.com>
---
Changes in v2:
- Use the previous MPTCP estimate instead of clamping @copied (Matthieu).
- Target mptcp-next.

v1: https://lore.kernel.org/r/20261129085228.2007714-1-llleigoing@gmail.com

 net/mptcp/protocol.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index af757fec53a27..96bb3cb254dcf 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2390,6 +2390,7 @@ static void mptcp_rcv_space_adjust(struct mptcp_sock *msk, int copied)
 	struct mptcp_subflow_context *subflow;
 	struct sock *sk = (struct sock *)msk;
 	u32 time, rtt_us;
+	int old_space;
 	u64 mstamp;
 
 	msk_owned_by_me(msk);
@@ -2411,7 +2412,8 @@ static void mptcp_rcv_space_adjust(struct mptcp_sock *msk, int copied)
 
 	copied = msk->rcvq_space.copied;
 	copied -= mptcp_inq_hint(sk);
-	if (copied <= msk->rcvq_space.space)
+	old_space = msk->rcvq_space.space;
+	if (copied <= old_space)
 		goto new_measure;
 
 	trace_mptcp_rcvbuf_grow(sk, time);
@@ -2428,8 +2430,13 @@ static void mptcp_rcv_space_adjust(struct mptcp_sock *msk, int copied)
 			ssk = mptcp_subflow_tcp_sock(subflow);
 			slow = lock_sock_fast(ssk);
 			/* subflows can be added before tcp_init_transfer() */
-			if (tcp_sk(ssk)->rcvq_space.space)
+			if (tcp_sk(ssk)->rcvq_space.space) {
+				/* Use the MPTCP estimate as @copied is
+				 * measured at the MPTCP level.
+				 */
+				tcp_sk(ssk)->rcvq_space.space = old_space;
 				tcp_rcvbuf_grow(ssk, copied);
+			}
 			unlock_sock_fast(ssk, slow);
 		}
 	}

base-commit: 9318e104d29ded01cebe4102a62e0b650d363119
-- 
2.43.0

