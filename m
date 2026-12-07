Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676442;
	b=je1RFLTskdtdonoayGL4228IFHwisG0a/SQewSH+w8Fci+sW7Dm5qMOWk1OXIDgxLTOR
	 loti+jyvMLEicIiB//ivVjb5WSLFLvvrHvmFEWsbuZ5rsTFRtoBOwIX+3y7FkGcy/PgJ7
	 dtx5VFhHlciZf1MhuUB3f0ECqVs6OZZhNBmEJ63Bw3A/VsYECKbWrUAqLaqbGALsZbMl8
	 HlFgN9nTd9aL20hcFzCrgeKJmBsEkRtWgvQ8kGRV8wEnr+2n5kA41IjzmmAYRGRFHWZBj
	 mX8QjvkLPifhSpnGBhyKmmy4epZkvwgtclhy60tZg99W6nEIgr2VAlgRn6AZzkc51bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676442;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/gXpTbvfHrLIjQAlq9G2RLH/U7Ms4kleuEi8KSP+gVU=;
	b=Rn3lgahAgX25zpYcY0JIJDkyZuuwvtb/Ga5xhi4waYJN2idMQHbv++C+p09ePaSSthFQ
	 cdiW/u5BTrjfNK3ABgCk6yQCaAxzmMrNIO2NGv7e4p8XO6qHRyqaihiwKARaagxBYhMsT
	 8Fz2LoabGqGM2Hh6byd7eXMChdc0Y6cIvqzXvzdjz/wycy+O6+ARxd/UN9ec96tS83wgp
	 7GV7w+HV5z3AkmQl7FSaI1tS/5MXfJaAKg7yJjFTnXJQXs8hy7PXRiAxlkjRo1dH1IBi6
	 hGmCgQ4BoUIyyh/CnPkoDEDRHnd22psD2c0bFwLkpG3NIT3jq7MF8VQ1r8ric8b2MkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=WcbNL9oj;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=NWQXE1k5;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202F3606A31C
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 20:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202F3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=WcbNL9oj;
	dkim=pass (2048-bit key, unprotected) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=NWQXE1k5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796676432;
	bh=+rDs/eAD4v4prb//Pf/xLc2OKIVa6yLBlequUItd3aw=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=WcbNL9ojp47XW6KqKzqwecpZEVtqIAyB2kiATYipGqDNmGp5N5naUQsnP8FTwrZRo
	 /fu+knFpFweq1K58xxxdrN7E7wqoxQN1jwcqan6R3LwJXWAYQuZKxjAfutUi1Tqk5k
	 i7sj0LAYVaFZG73aizmMNMDnCqofywykvcEFYyZRzLm6okUhQs4rCxjBHRSBpzWkZN
	 1lE/ccdB4WFcsmmuG7rT30N/En05LjcReZa803LIc6NKQFkRHKGvnYrjlovzireXME
	 eudZ2ckLVVHo3/hU1Ffpsa9wgjOj0eTe5y6HFYbV+8ZQfFngh6A3/vuIrTMNSomy1q
	 OKZjaKmrj7VRg==
Received: from kr1-hmac-real-0 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id +zD6YDfxQ3aY92Gh47qoCw
  for <mptcp@lists.linux.dev>;
  Mon, 07 Dec 2026 20:47:12 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796676432; bh=+rDs/eAD4v4prb//Pf/xLc2OKIVa6yLBlequUItd3aw=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=NWQXE1k5Hppi4oeBzFKZ8wpnCHuUYHjU6NzHa+bVAPjbDLGuGnU2KHJSnWoHeKlde
	 XThW9Xvmqr5eGYeXiVYoIua2pD4vS+8YEDK6Sg4QwU4i1JeOHwzFklMrIaySoUhqs0
	 AYRQsCS8S9Rv6fZ39dmMMpPYPf/55sC0QpiuM2AZYixRoB+fzZIJvwlrizE/UVix1K
	 zZHKlJDfX4lKNJefsRSBZTGEYl7HZbx3YZHA1/o0RaudNg44hnjmbxeWFw2DNT15kN
	 URQlMNQd7eCl+7LxELQnmTf1FBLwXITm3kBXHU0y7METkLYLyXN0bWh39o/BZDw/Md
	 PotKuit2YRQkQ==
X-Session-ID: 1W3HQLgQSki3PjOHJgOxTw
X-Works-Send-Opt: wdKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAuZjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: IwKdFoMlFqJZ+HmwKqgd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id 1W3HQLgQSki3PjOHJgOxTw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Mon, 07 Dec 2026 20:47:11 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kalpan Jani <kalpan.jani@mpiricsoftware.com>,
	netdev@vger.kernel.org,
	mptcp@lists.linux.dev
Subject: [PATCH net] mptcp: pm: reset MPC endpoint ID after flush
Date: Tue,  8 Dec 2026 05:47:11 +0900
Message-ID: <179667007695.285824.12551496470670154530@skku.edu>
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

The in-kernel path manager keeps mpc_endpoint_id after flushing its
endpoints. A newly added endpoint can reuse that ID even though it is
unrelated to the initial subflow. Deleting the new endpoint then translates
its ID to 0 and sends RM_ADDR for ID 0.

Reset mpc_endpoint_id after all addresses and subflows have been flushed,
together with the other per-connection endpoint state.

Fixes: 3ad14f54bd74 ("mptcp: more accurate MPC endpoint tracking")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-253531@kernel.org/
Suggested-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Related v2 thread: https://lore.kernel.org/all/179654229702.483753.14916978481562491065@skku.edu/
Matthieu's review: https://lore.kernel.org/all/24d01131-a16b-496d-99f9-69e05704ef72@kernel.org/

 net/mptcp/pm_kernel.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 0c16812c4d36..b5a44988e863 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -1271,6 +1271,7 @@ static void mptcp_pm_flush_addrs_and_subflows(struct mptcp_sock *msk,
 	if (!more) {
 		bitmap_fill(msk->pm.id_avail_bitmap, MPTCP_PM_MAX_ADDR_ID + 1);
 		msk->pm.local_addr_used = 0;
+		msk->mpc_endpoint_id = 0;
 	}
 	spin_unlock_bh(&msk->pm.lock);
 
-- 
2.43.0

