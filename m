Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872875;
	b=AH8HVX+mb2vPc263Ik8IULHGaHBCVCwIz5zbBu8wK9ucuEEsRJsI+3Sz8849leOvvZtl
	 LuAOKbJZreHeEAJHHxmqzZNODu0AgyLWtsaVWf4RbWerQimUH3Lry6C7D6H/DXl+izqXY
	 nxwfZZQ1czLfT1ljLZtlhwP/ktrwwSIZ8xriCWl+usy2JPdGgvl4jFYvJxuEqLLdN8g/U
	 WtZqGwDg7sB1dufSlspdJCCmdN/D54qXqh+Tg3Gnxyl+IJAvpMxohDO5WkOTLkr0FBe0c
	 CKq9nHRkuYwqBE02CjlscCHhbzA6bSzUtr03QkBwa3MGp7XNgwxxXkKo/u5jMLPsLfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872875;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l1bTzkGDXXqOOVmJrexlyLbuPqY77PvYihiNbbcMbi4=;
	b=L5en3TE5wFA/QxQdygYUfAkp70Ez0+vp68g2jLjDkXSF4+gWKqDMlMxIt1Fjzpa4/q4y
	 Q77vN2Q8/0UW/rWjhBzAqedZKhDIz8SLV/ewYbXNT7+WTww1VkU/wrUwrgsBq9sVCM/VI
	 0yTo8EMyjKb2bwG7lZzRai6YVba4xvv0574x8x2loONoWpdg8UeoFsrYZsZ342UBK2nbb
	 FY/sFXeoiXNQbm/TZg9AJiaHtiXjQAWaDNkoxDHSNZMe2cLe6sFwql/Nx+UqipFk19uJY
	 1kD+15TcKn+XJDBdU41SADAwWEAmSLdaEQRoIr+ueLsrK8l0ZDo1YUVX7qfaZK/x0Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmhZRpzB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CFC606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmhZRpzB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7DF01F00A04
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872875;
	bh=l1bTzkGDXXqOOVmJrexlyLbuPqY77PvYihiNbbcMbi4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=gmhZRpzB+n+q59i91ugo5HzINcCb9jKgJoj7hOlAZQGs48NMwoYeeqAU+Ke9NPKpl
	 tfmcNrHMjJcF89PdEQX1a/oCd3TcXjHSavLWHY2Jrs4ymCFL+zj/03pZEJSRvKd5FV
	 BtzMsjZJXCe2jMjsCRjOAcu4ko36dHWwVG9VLBSlECV8KH24zm1p3Eqa2yYk456Inh
	 6poTAz2bAyfynC2zpXhW3tra2Jp7p0YhFeXRgEhse4Ub53Sod4SOKxz1KSa7iQuy/r
	 gKrLfzfzXx9PA5MPJH999OGQxCplTbTzvXBpYh1G/MyYo7tZabfOv9xay8KqGL5Iw4
	 Gb79C+BRddocg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v15 03/14] mptcp: remove redundant orig_offset in carve_data_frag
Date: Thu, 10 Dec 2026 11:20:56 +0800
Message-ID: <cbb8e41654f5de08dde5fa84186b53e275c4d345.1796872674.git.tanggeliang@kylinos.cn>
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

mptcp_carve_data_frag() already receives struct page_frag via its 'pfrag'
parameter, making the separate 'orig_offset' parameter redundant since it
merely duplicates pfrag->offset.

Simplify the function signature by removing this unnecessary parameter
and directly accessing the offset from struct pfrag internally.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 8e710d09e3b3..69b6328b4ac2 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1312,9 +1312,9 @@ static bool mptcp_page_frag_refill(struct sock *sk, struct page_frag *pfrag)
 }
 
 static struct mptcp_data_frag *
-mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag,
-		      int orig_offset)
+mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag)
 {
+	int orig_offset = pfrag->offset;
 	int offset = ALIGN(orig_offset, sizeof(long));
 	struct mptcp_data_frag *dfrag;
 
@@ -2178,7 +2178,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 			if (!mptcp_page_frag_refill(sk, pfrag))
 				goto wait_for_memory;
 
-			dfrag = mptcp_carve_data_frag(msk, pfrag, pfrag->offset);
+			dfrag = mptcp_carve_data_frag(msk, pfrag);
 			frag_truesize = dfrag->overhead;
 		}
 
-- 
2.55.0

