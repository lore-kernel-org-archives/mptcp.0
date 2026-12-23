Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044082;
	b=HLwj95xmfgczcBClvnT7UiuN0y8+EygMZNR9qVHKExM4198owm3sa4K4Q3BVtqxEh7ke
	 o8FKT0+wrUzLZ3ekJnWgLi8uBawSYWxTBHoQLcOwi7JOrzk/+fAQSn8CgxjtPYB3XMwgV
	 ZnlV2OrXWPL1mKyo9kjCJeJkaLhvGaDtsWwVtnbgCIw13oX0K3hrLYXkhrCALN4dQ8Gpm
	 u4M8gORgGBxCqCFeKrmc7WwMprB7cjs8C97e5nr/gmkfNOi66S6LgSZEGqsFcDcsuw4xo
	 /SgN209epcznWiEJZsvl9LiVzAc6S1fzVynkwh12Y6955irdLMxzVG0aASI16KmtQ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044082;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TlPNCaSPk5KKAoVMMnHpeOc2AD3UXVJtSom/Er+Cuag=;
	b=qO8flkUBh6KdUJh7OIM4rq0d9MMBUEmf6D1wzJkMFf+KvfAtO25mLvScsb7eC42PB48+
	 AtqT/M2UaWckCHe1v/rAVEvhPx6JUbQgbNpzfp5uZsYpI5MBQ0aihPQdg2uClY3J2PBeV
	 VmzhPnWL9b9PpBQ2qmfluOHs+sPgLR7TKjsG1gT3898fTJo15q0mNBCc7XjTBoSCFfFLf
	 driiIaLT7cK7h1GTY35OV85xWtkUOhO13NSS2lcTqCA3K7w9b+1VX4eW3vVGcCGphmrkN
	 xEMghTKa8/JlQ4y8v0kM9GdHHXLoaV+12+CmY+qU1LbQdt154waF3Y1o1VfZVMkcC7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5BVzNfU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE746606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5BVzNfU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C5AD1F000DB;
	Wed, 23 Dec 2026 16:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044081;
	bh=TlPNCaSPk5KKAoVMMnHpeOc2AD3UXVJtSom/Er+Cuag=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=T5BVzNfUdKZzlbO4vqmroNPSX0fLQ3TeXujFpAf0cjDvgCsRu7Bg3wdwUe0ny/C4E
	 h3kww2lF2N0hU8FdjXhRj/NXDr+ByWfnHqjahBtCKov0XIVhb1nHGTHoNczVEA883W
	 iUgKWKBSfssXB2KNESaJCEUIUHMH9GVBTZj8FHGSAM6kf6PCByRQ8HYsrwHT0JLqop
	 GPrUlv3LdTGrnoOMn3E2wSUTn9kVWuR0V6vrISLoG6K0JdCi5yBD+K9Rbv9729XoZc
	 4dSLu+oVtDNwqbXV8SUBo2zVyU4Ty2VDU8JbwCPx8iTPv3lHsI5B23wo9IzEluFOLt
	 yVoiOm1Y1axHQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 17:40:39 +0100
Subject: [PATCH mptcp-net v2 16/16] mptcp: pm: kernel: laminar: set ID 0 if
 needed
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-16-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1484; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=UBk6eE6d1EwQWcMuWB0Ehl2U+w5DsKExOtXuEY8zUck=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1fy7Ib3DKYf3srXy879jBzI5jZh9YTlrvOGV2v/a7j
 LeWiQBDRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwESWRTAy7P5/+vKvYwcDX5XK
 Tpkdflhi85m6tWyq217Oz0ipOSH+8zkjw/5VF09HXhXW/rl6AXvrhI4JYYGeSpJr+SyizkkcDRA
 4yAMA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The address used by the initial subflow always has the ID 0, even if it
is linked to an endpoint, with another ID. When this subflow is closed,
and this endpoint has the 'laminar' flag, it can be used again to create
a subflow to an address announced by the other peer. But this was done
with the ID of the endpoint.

The other peer then sees the same address with two different IDs, and
this subflow is not closed when the endpoint is removed, because the ID
0 is used there. Set the ID 0, similar to what is done with the other
types of endpoints.

This issue was found by an AI code review agent (Sashiko), and can be
reproduced: the new subflow has the ID 1, and it stays established after
having removed the endpoint.

Fixes: 539f6b9de39e ("mptcp: pm: in-kernel: add laminar endpoints")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/pm_kernel.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 4b450f543bde..8d024c35f1d1 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -575,6 +575,10 @@ fill_local_laminar_endp(struct mptcp_sock *msk, struct mptcp_addr_info *remote,
 		    local->addr.id != msk->mpc_endpoint_id)
 			msk->pm.local_addr_used++;
 
+		/* Special case for ID0: set the correct ID */
+		if (local->addr.id == msk->mpc_endpoint_id)
+			local->addr.id = 0;
+
 		msk->pm.extra_subflows++;
 		found = 1;
 		break;

-- 
2.55.0

