Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851156;
	b=xrQBuoZtOUA7MMx+BweNxYoUi9RhMYOTqfm6pie4939RXV94ygVZwGUlLbkT2/BSe4HI
	 GOtDlS84MypPDViT2Q17NNiks3bZ34ZtFrxkMa9/3/QBfV/zNTIJzGblEAArWvSif/KOi
	 OPj3UKltlyeZoHzPWGWsiuaZC57/33jL+uGYZEMjGIpi5vdYJO7Ea5yYIMFpR6S7LGObb
	 uiNpRoFj3kwR5NKYqONqvo6w4OHLZpV3xtL6l8KyKSGl2RlZZ3yUcb93ec49I+NcB+WEo
	 ZCQoPEkx6BD3EBrTzK1CfyLESNCetg1mN73YQfolNipiVytXTjdDg7ujzT4cTk2kGgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851156;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=peY4sobmwVDM5qymOkhhaF7C7m3pirgypLTtisQYbKs=;
	b=1VY6QjsgCF6vc+ea/+eItL7CQ8gZQuVExYFZ83DdI86CNRl+huU+ykCv56Pld4zouqzP
	 x4EppiQGO9+cpuFhbPK/8I3s1wg1GhH38zL3DNFQPQxwLO7Y2KTToyhKMteTax/KKxY3/
	 TF2vxiMJj6ohrWj6cQ/3ztJtRZUpP8tv2fZVe4/wVVGa2NXlRSIHTZIBmI03BuTJJ7IEY
	 gPd2Y8GyF6Gm4Blgh+4Feglvp9+agrPFrFFPkTMRmgJUxRYURJgWAl/5NCW5Q8qKDnuJi
	 g935uQEr1T8F6wPInrywfvsZsZFjP1miuHhb3AruMe8Sl/bHs01C6Lh4uibYruQmo4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h+j0Pr/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FA860A381B
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+j0Pr/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A03B1F000D9;
	Mon, 21 Dec 2026 11:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851156;
	bh=peY4sobmwVDM5qymOkhhaF7C7m3pirgypLTtisQYbKs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=h+j0Pr/Ospi7E77k3T9zTjbjxcBdqKSEPbEP34UeIawvh+/Wi9l61lIVUs9yPxnNm
	 SoyvWMTjjztLRuI8v/pjx5xqCtlx03UCEXKASvka3e5A5FYGsbsh1WO/3+E+UV+7kb
	 LLkaz2gKZOmCW22UzAEH1TE0BsE8wnz+cFdV2i63rmxkFCWa5tqQeGMRcFT3k60Dx3
	 Fs/z9ELz2/InoWb3vz0DeJOvcVy/SMQ2YtIb283ttgUj7oeVcwbCiB63wnTXKkHP8m
	 q1mGYMNJQ2gBAhJV9Il7wVCkHqpaNJ7mf9Mn4oz3V6Q3WtQifMTNzrNOZRr3FTjwga
	 bZiW2CJWznLjw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 12:05:30 +0100
Subject: [PATCH mptcp-next mptcp-net v7 12/15] mptcp: pm: restrict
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
Message-Id: <20261221-mptcp-pm-userspace-id0-case-v7-12-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=diNgDksfHlCHj12ucqFDhh6xZe8QmzCAYKr19nk5au0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI1Odj/z+1nn3tx6uvuhiuXLkT73DV1iOCaWPki8eq5r
 k+TpnN97ihlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZjIJi5GhrUfD0XNPj/jn7mw
 GEPiDyEXg3nv79axSnRZzP8puvakoT0jw9abnbIHlixp2zJB+nKYR3bz7EcJ+5fpGqh7rTCJXt2
 jzAUA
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
index da92e8add689..a2597a101db1 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -1174,7 +1174,9 @@ void mptcp_pm_worker(struct mptcp_sock *msk)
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

