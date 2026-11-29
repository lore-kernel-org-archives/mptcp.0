Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942352;
	b=mCThPfgHJbrUIM2lfXqWqCt88G7ds7xSG2kq+F59pdFdMIvkFIkadl+wG7mVWLqbQqqv
	 0200hUR6KxG1QItZ4Ks/VAGs7qcAkPuX+X/LbL54oaJkw0eAqEISPSjnuNVallvafcy5i
	 kuQuPV9er3se3/C6VVmTOdYequJnfF01DgdHZYDSFGEw1wKezFg6hfaEMDJekfTpF5ANG
	 9U05K8PE8LzvBerzMG802K0U8EGFKQ928X5+As5F/VV5zCMcDnuCeMLbaAp2LkB4XgjLj
	 i/A7+R33VlEJZhCNvC/xveEI+5I730zfeqO2scHCOmE4jv5Sp4KhAaLwc4MCl47V9lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hQytVItvJ95OkVOQugLSKfPFK8k8LqsEenpsaxYxqLY=;
	b=j1Aqx0y1VVHVlxihnXvICEjid8yTiw2tzpEc3V5Tn6SvB6e9ZLPrILEIWKA7dbUA76Qz
	 FgIeGjkv5KC+/Qbe57MiRu0X4PuFitGx4M+ioItMgXoqr7ZmWZIsB/DnTNHrv2eCpr9C/
	 fZnARhe+mxirVl1Ei1c1WjRJnrdLJT+/Sb/Ns5gcXxLrNJ/ZOgCScHPz4RH9LbosCSN2E
	 pMS9KOPkT3nkMh7eyNp3ZlJx1s3uTvcK5jsWDta+lFKM/ljGzsb9h0X5UdhIB+P+bRSrK
	 RraqooZPUkc8t7rEtobFrDzJQ0ylmyvznfXuJP1WxMlvw7n6oWBvM7fW05WfKZweisw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWQUkXc7;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54A0606A31C
	for <mptcp@lists.linux.dev>; Sun, 29 Nov 2026 08:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54A0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWQUkXc7
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386c336eab8so6221391eec.0
        for <mptcp@lists.linux.dev>; Sun, 29 Nov 2026 00:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942351; x=1796547151; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hQytVItvJ95OkVOQugLSKfPFK8k8LqsEenpsaxYxqLY=;
        b=JWQUkXc7bijvW+lkcIjNK8cLSVwy3l1NsK++9SnrO4mnuH86uoqtho5pthsyMaCJ3P
         nXQk1eu0A1qeTpDgFR4jaHhyrw4b436E34Lml7KrdF+8TkLYj6Z2SP0Y2XUqXHzryTOP
         0cUZFu8HI7kUBv4yEi+SBgoL3/ouP8akPsrAouBMbftjWBRsCs8RYgnvZLbc2o9TTfXn
         sPaCbmFaEdkhNRvhZqhr+3iLQfm/laUtKIY1v82NoNCIbIDurH67X8IEffOvEqW019US
         1IAmHBQNvdSzYAspY3cYuVMyS5yeXaavKFyUrpkk7qe5hIZcEljEufV7soS1YCcH57E7
         +l1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942351; x=1796547151;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hQytVItvJ95OkVOQugLSKfPFK8k8LqsEenpsaxYxqLY=;
        b=rHzRSQ0sziRoKWDxu3DrfOt0NI08fszgZe7K7OhY8fK21DDKQ22po1cDmCdenJmMto
         SbftmK7J4lK6DPPRFQSKdL36BLcgEF7F10EC20icTrF4UWgH18FaLP0QKSeLNkyMI/51
         o3Qtqu9MwjujYqzT8uffYpgxQsiJnmUOVnU1+k3xgWrJ1SlU8Lh4C/xg3Pt1iTxryV6G
         2tRLCxJjRavDfAiw69I5gflOzwt4pAZOdOxmQnwxA1QHam4QLkV4bkU/uYBkL3lokOrx
         KYu5YqnBAZYDaGNp+aTuTnGmcl0LUKU4ciO4OnRymlz+AZAMNK+F7dOJ/ueJJsYdyDbU
         4qpA==
X-Gm-Message-State: APuU4Z8XUDKldIW17DI/EvYfepePBGevevf9lT+xlkdLigc/iLtb68tg
	LqFqHcyH+K9NsVL2w4Y2Br/eleWCqr4o4BwpglYQjfRbVsI8gzo3DCrHaPxJpdHSeQldJg==
X-Gm-Gg: AZFdTZdJReTelQOQB/XwLQVkstKPWzCA4TguZ9oijavfihnxDdlm90g+ni3TaKoO2BT
	bhHAs0caFenb3ssvv94Xq2FZeIoNNSYYLVrsOxetFcE61hQXfHO9OHuxdhzpKx9SAbwN4gmYhdN
	bAditebnX2DemwnJmqf9rZUC+p+s73xZ0tH5dYZ3ymW632oCeHvsAlaTXErDLGS6wuppFnNbfCb
	FL9Exg6WQAxWGEzBuqXeCrpXlr6v1anv7nqmywbAam0I9NkRC8K+81pJJTdqvmvxWrv7sNIoco+
	7S2ToKu3kyhIjSNAlby4PrwPrJrE29RXQ6wtZryg2ryL2m8xW2RFhoZIFKkyRa1sZViRu5Vodur
	5JCUFtWBhJegsh1p6Z7vInlyhKcUYmDU3qQ6W8WNUfVHFAsCD9xF8grXBcQu9CSWOlHQbzQN2F9
	rEgbkRs5OD7wv3snZzRz3a1uZgcXx3nNmt3wNg4DF3pYBVSSDvMS51NvIVKygV2HT9Sir/h7KIr
	4/hpVljU4f6gfdB3ut8CnniHqqOAfIOrNFqBUGbXJypi/syRRnYPazU38q8+skvmNiCziLW5/qC
	9p86Nkr/yKssb3kq9hLI9oBT
X-Received: by 2002:a05:701b:2603:b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1b5568aaca4mr28126872c88.3.1795942350641;
        Sun, 29 Nov 2026 00:52:30 -0800 (PST)
Received: from localhost ([2605:52c0:1:e99:982a:f6ff:fe2e:6e83])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm69556461c88.12.2026.11.29.00.52.29
        for <mptcp@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 00:52:30 -0800 (PST)
From: Lin Lei <llleigoing@gmail.com>
To: MPTCP Linux <mptcp@lists.linux.dev>
Subject: [PATCH mptcp-net] mptcp: avoid underflow when growing subflow rcvbuf
Date: Sun, 29 Nov 2026 08:52:28 +0000
Message-ID: <20261129085228.2007714-1-llleigoing@gmail.com>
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

When mptcp_rcvbuf_grow() grows the msk receive buffer,
mptcp_rcv_space_adjust() propagates @copied to each subflow via
tcp_rcvbuf_grow(ssk, copied). Because @copied only had to exceed
msk->rcvq_space.space (initialized from the first subflow), it can
still be smaller than a later MP_JOIN subflow's tp->rcvq_space.space
(e.g. with an MTU 1500 initial subflow and an MTU 9000 MP_JOIN
subflow).

Passing copied < tp->rcvq_space.space moves the subflow's space
estimate backwards and, since commit aa251c84636c ("tcp: fix too slow
tcp_rcvbuf_grow() action"), underflows the u32 (newval - oldval)
slow-start delta in tcp_rcvbuf_grow(). Sashiko AI review flagged this
path while reviewing a related autotuning change.

Pass max(copied, space) to tcp_rcvbuf_grow() so a subflow with a larger
estimate keeps its space intact and sees a zero slow-start delta, while
still accounting for its own out-of-order queue and low_rtt policy.

In a two-netns test with MTU 1500 MP_CAPABLE and MTU 9000 MP_JOIN
subflows, a 30 KB read previously moved the join subflow's rcv_space
backwards and inflated its sk_rcvbuf from 128 KiB to tcp_rmem[2]
(32 MiB); with this fix, both stayed unchanged (~56 KB and 128 KiB).

Fixes: aa251c84636c ("tcp: fix too slow tcp_rcvbuf_grow() action")
Link: https://lore.kernel.org/r/179516297347.3136.13553293180683672285@kernel.org
Signed-off-by: Lin Lei <llleigoing@gmail.com>
---
Discussion: https://lore.kernel.org/r/20261129063755.1972521-1-llleigoing@gmail.com

 net/mptcp/protocol.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 550e7aed42a8..c235e714cfc5 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2352,12 +2352,14 @@ static void mptcp_rcv_space_adjust(struct mptcp_sock *msk, int copied)
 		mptcp_for_each_subflow(msk, subflow) {
 			struct sock *ssk;
 			bool slow;
+			int space;
 
 			ssk = mptcp_subflow_tcp_sock(subflow);
 			slow = lock_sock_fast(ssk);
+			space = tcp_sk(ssk)->rcvq_space.space;
 			/* subflows can be added before tcp_init_transfer() */
-			if (tcp_sk(ssk)->rcvq_space.space)
-				tcp_rcvbuf_grow(ssk, copied);
+			if (space)
+				tcp_rcvbuf_grow(ssk, max(copied, space));
 			unlock_sock_fast(ssk, slow);
 		}
 	}

base-commit: 8bb3ad7a62237c9199e0af733168fff4ee3a5be2
-- 
2.43.0

