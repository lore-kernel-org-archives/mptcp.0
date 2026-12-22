Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943351;
	b=tKl8f207ObRvlare8AaQCA22ggR31EUBh/+ZYPDBkcDtmgWp7QExkr3qtB/XzLaKRcUU
	 gHqmpYhk8PMwewNRrWrWEj17eWTbMcrBd6BF9WhslRHf1fONaHovdPyJ+cnsb7C/DjVsq
	 wcyTgnoPP3BMzc16r1NDleHKzsFPmyzwWbEdsKLBrj136fQ3Qpj90RFSEedLCDZGxGVv7
	 7C8F1BNYsXHQxVJbaNEDF6qzwp2kb+nh+/8NdFpJ+pmrvgsNVlL6k6wbf86+VhlIId6xt
	 p3PUY7pV9XnHjUQPl+zSZHo17Il/FiD2/1iwAiCmfZK6Os4sxADaR0zijloz6E3fXQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943351;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PjYpAhGdus6MsDVqYYjlSgNAYV10W/uqeMf74AQgpHM=;
	b=G57/FMglSJpsTwbvLtzjJPS19Pekd9yw+Ha/3e/B1dl533j99JBxMiULXGQVlXVgc6S8
	 OS/wSIwgnQfpQTJWNPe24y6CPW/Yf0m3EICrJab0Kf+CwPt4TXcNTfmU7wqlKgSCP9c32
	 U3ufVuNBnqs45giVcYq4G6Ynn2/zVFoTTLeGgoLbjG94secXRizfSunQ+bCQcta4ovEWW
	 xb0vnfffLGxvNFKdjKaPXYw4GqZTpTH6f8LbmN1p0LrwrhEuQstp8Gn8+D0m81FX7cvJM
	 M9W5FAXvNtZYV9CtKH9TePq0aZQ/zpgnYzaI5UchNODfINhyh2R1NybWsJ4ByTadlnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkmBl9Zf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACD7606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkmBl9Zf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B1751F000DC;
	Tue, 22 Dec 2026 12:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943351;
	bh=PjYpAhGdus6MsDVqYYjlSgNAYV10W/uqeMf74AQgpHM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LkmBl9Zfpf9n5TXZZyxQvgGMbAgRZKF7lShQEZGRE5UUXGBnjncG4bGRU8reozd8M
	 hSNcJRiJW6+S3KpkSSTme4Wc2KBa6ShR4pIigcm1/+Qf10zBrKAY4Ir3nrzJC+wUYl
	 uF3v7gLT6ke+4vc8Ofm1Uynmm1uupXFmub0mBN01yqPugisXQbZXFDHuVPMpBaXsgg
	 nDh87ODGmqS5UunNkZB6G22XXGTCwXJpFuN4GnBs8gVejF3+ccj9dELyML2RBOC7Ib
	 yVQT5gWhoEKb5qJpTDnpCdu91rqZuS5xTS/S83CQF/EXUfPGKTqLcortbe0q3PyLio
	 dbmmzGxfYQQLw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 13:41:38 +0100
Subject: [PATCH mptcp-net 11/13] mptcp: pm: bound extra_subflows admission
 on userspace PM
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
Message-Id: <20261222-mptcp-cmason-fixes-extract1-v1-11-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>, Quanye Yang <quanyeyang@proton.me>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1772; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=IJO0W7WMbaoJlY7YR75zq3nnzHvcI4ZSx41XjDoRVD4=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1CjQMUvdP5Fwuv8/medTq+zP7zq1i07EL0dDlnF5hP
 Nvm3//mjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIkEr2Zk+KTqbqba2nBGP6mj
 bMWx8q0+705MXLFoV9rzEwc/eCkrtTH8lYrUEnq13/NFeGvPXcNJcWb5QleVxFYdf7Ut9IdM6ap
 uNgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Tao Cui <cuitao@kylinos.cn>

mptcp_pm_allow_new_subflow() increments the u8 extra_subflows counter
for every accepted MP_JOIN on sockets using the userspace PM, without
any limit. A peer establishing more than 255 live subflows wraps the
counter back to 0, which then makes the underflow guards warn on the
next subflow close, and corrupts mptcpi_subflows_total reported to
userspace.

Refuse new MP_JOINs once the counter has reached U8_MAX, so that it
cannot wrap anymore.

This issue has been reported by Clashiko, while reviewing the patch
adding the guards. It has been reproduced with 256 MP_JOIN subflows:
the counter was then back to 0.

Fixes: e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on extra_subflows underflow")
Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629
Co-developed-by: Quanye Yang <quanyeyang@proton.me>
Signed-off-by: Quanye Yang <quanyeyang@proton.me>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Since v4: new, from https://patch.msgid.link/20260904051150.1196427-2-cui.tao@linux.dev
    commit msg: how the issue has been found and reproduced.
---
 net/mptcp/pm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index ba4de4a7fd2b..3579c76909c8 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -563,9 +563,11 @@ bool mptcp_pm_allow_new_subflow(struct mptcp_sock *msk)
 	if (mptcp_pm_is_userspace(msk)) {
 		if (mptcp_userspace_pm_active(msk)) {
 			spin_lock_bh(&pm->lock);
-			pm->extra_subflows++;
+			ret = pm->extra_subflows < U8_MAX;
+			if (ret)
+				pm->extra_subflows++;
 			spin_unlock_bh(&pm->lock);
-			return true;
+			return ret;
 		}
 		return false;
 	}

-- 
2.55.0

