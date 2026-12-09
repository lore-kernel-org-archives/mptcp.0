Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808875;
	b=JKkXQfEhS8xxNXHo/GMXb21wrPtlVBrJT0ImWvmE17I2+Rp0VIqKCB2uQiFdlCAJzqyO
	 Ds6YwyI/Tml+9mQ8DGkVPKV5mgpCgcY3Kyz1qsCE1DM6ttZxEIbTqZBGq9lQ+Wmz9cMBl
	 yUf9AEIShL2XvvHO3AFgfH9Mch3X0bhel6McAn1Hp7WL3Q7W7fO+oR2rn06qaLjFh6UnJ
	 EAT25ek61Me+8iFVzpv21asb2jU8SszmE+z7caAehVS8casOsuCwqU7x3PwU+u+CNDCUE
	 rpawZwfph9JpYn51W5atilrgLxFeBdQM9WovaDIZcS7v+7wBQV07vL9svizC5Fqsp8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808875;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l1bTzkGDXXqOOVmJrexlyLbuPqY77PvYihiNbbcMbi4=;
	b=Fp50ONXQRMRXyUzKaf2DtbVgOYjdE5pCzDu2zoEoKF67Z6bWF6Wa8/F0IorLo/Dkv518
	 k6yi0ngyY9BWQrP78D/jG/K0NnZZXVKzJ8ZiDhSqxJAnYaDMPA8L2njJ5vjCpKmG8CTup
	 H1vv5BGGW3ENv4rFhLpC5Je8vg7ken2EQJLhA4zXcWtDovaFhFutPqiJxIuHRVW0ZiJDF
	 W5jbbekhAPPd29gcy8ROt8rCXdVQn3+DrGJZWowiBkz1hjoMPvy1caVDRxJ5htiPo+Q9o
	 BX2jH5joB6CCNGz+J59ZqA8h0H7YN9COUitN94Q5HK0RKua8FjSaoKJmv5eCRxlWhqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MysX4sNq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2571606A32D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MysX4sNq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C08AE1F00A12
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808875;
	bh=l1bTzkGDXXqOOVmJrexlyLbuPqY77PvYihiNbbcMbi4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=MysX4sNqOcNQVQRhXNaY0bOaoYwg31dlPTQRRXk/f1p+fgpxzpmYsTYM0+VczkOrR
	 ++rrM7KUEPv9ZatyId7OaanV+wRGA5k+pmxCklyHFlKl3hLH6qGBfnAYBbOf6Zd5Uo
	 s/1Y/Ngu4fbLAjKENm17VO6ZHfCNP98lOo/BHyUGNUm7eAD69Xv1yeIP9WhyCK/gna
	 SJI+PKXAItNbfwM8igHY4O7C8miaaZVvdl0g5RuVMaeVCAcF0l2BNFZGJ5c9pLHwKb
	 EdP/ynH0Kz5YhdlpEwHIdx/xINsS8RgQdWwptPcIgvrdMXVsJEZn2+DcpIsNFSjd/M
	 uKejI2LgLDemQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v14 03/11] mptcp: remove redundant orig_offset in carve_data_frag
Date: Wed,  9 Dec 2026 17:34:19 +0800
Message-ID: <966dee5031d942291991532f5e4d3db2914c8a4c.1796808587.git.tanggeliang@kylinos.cn>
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

