Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546079;
	b=YNe241tJvjtbA8qyG4aPzkQ0sJYetOJRAOTo06R58ikXCyeVvzQSEKlE8s17Yhmu/qQZ
	 FLJz4DcioYkZUZXYzB0HWyE8h6gIfYdWEEhYgomehnSob3N1a+IAcEuni8It28uey3pwl
	 tGHRE9j66svYb1dXcQPOINuCrH+KsNvIJiEQj54Df8W53dL8gYnBMtUwi7eBPZMN4eIkK
	 672jXmSk4u51kWC9cKVIxBBvl8gFNiQs0KKgb69ol2MxxZg6AKnIYIrZdYKQHlC1QDV5/
	 bAtkEWhf7tAJOGX62c13lHkQ+weDrkKDmaLO78gYVAiXM5yDcL8L5+COpQQqj9Uc54g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546079;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=njQDyVWx7OmIcWpKzfidjxqCoHMnNk6ZvxrkmnzvUuk=;
	b=voojzh5bwG2ha9AFS5g2s8DU4Yanh+PpHQo+RA3XZJ3UR8+GJy9/BlSKQDSQfBYfBwgQ
	 hiTga8XWP57PnhSnRYICuqmUTUYTA65Ua0Ei6INGsJdm0vRnMbb5cmqHtMzpK978Lo8yZ
	 H8Z0HcxNEJjo4a+tjzZZ04SN0JCxh4iQxOH+lEP5EhcjJc7yQvJro65czU7rv4VTg0UR5
	 7+78um8MHHUXbz7v93aQsMd8BTiitRSV87YahEELT/sdbu6gaW+FDCuvbfcyJ0gALIjOJ
	 Q+VqkOPfwNtJxg8SCWEMh2xoyLZZTK6c4T31u1AU2MTkYBJ8VKcg2VDFLGBx+unQnHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oukVckyU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8A3606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oukVckyU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976761F000D9;
	Tue, 29 Dec 2026 12:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546079;
	bh=njQDyVWx7OmIcWpKzfidjxqCoHMnNk6ZvxrkmnzvUuk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oukVckyUNWd5rCHRsJMM9Z5FvtXnhKNVij8iiZ/JtwOaIT9cegbPaHGvylOb9ATKw
	 LQVdpSC2q76WLVNBs4dHybabE9n6Kf6lgqUSCl0blRP+26JnJhhPx4XX+M3+Y1LqG0
	 kaTfppPb1W3khMJA1O93b62JxbT/rqRWwwhbsAJ5s0wcbtDgYO6zKgIAgLT1OpCH6v
	 PMLalJiZSeeYCNCuPRqzc98u4sGgoaVJluOzPVEjq1dRkMJ0H7TKjDik1nU11hsj87
	 fauai2XzP8/zjOvFDX9XtQUzvYquhSiI7KzV/nTGVDXbtcX4ivz+pFLvg+y6qIyT0m
	 67pGGbm3MqUzQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:21 +0100
Subject: [PATCH mptcp-next mptcp-net v10 16/19] mptcp: pm: restrict
 in-kernel worker actions to this PM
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-16-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=T7qpTvmol2OEsccFf9PpS/UPe7+RyihPOfvXp8BTchA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNF/XFKRwqeb1N7Xy4Tc/c6NpL1xl27RRqY3//e4dQq
 0vw/aiSjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgInsVGf4K3em+53Tuyr2XDML
 3ysb3/9TPb+9uW6B+66WKr7M9o175zIy3HH+Jar74uILRwvvp4nf+3fduD7xZTrr7z3npvo/XKU
 9nR8A
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The in-kernel PM worker actions are only scheduled by the in-kernel PM:
no need to check them for the userspace PM.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Not handled: a mismatch between pm_type and the path_manager, if their
sysctl are modified while a connection is being created: pre-existing,
needs root, and only for this connection, where the worker would then
only take the PM lock for nothing.
v3: use !mptcp_pm_is_userspace(), to handle WIP BPF MPTCP PM
v5: for mptcp-next, without Fixes tag: these bits are never set with the
    userspace PM, so not a fix. (Clashiko)
---
 net/mptcp/pm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 813bf9ffd349..d7915481a1d3 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -1167,7 +1167,9 @@ void mptcp_pm_worker(struct mptcp_sock *msk)
 		pm->status &= ~BIT(MPTCP_PM_RM_ADDR_RECEIVED);
 		mptcp_pm_rm_addr_recv(msk);
 	}
-	__mptcp_pm_kernel_worker(msk);
+
+	if (!mptcp_pm_is_userspace(msk))
+		__mptcp_pm_kernel_worker(msk);
 
 	spin_unlock_bh(&msk->pm.lock);
 }

-- 
2.55.0

