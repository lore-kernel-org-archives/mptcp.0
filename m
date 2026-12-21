Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882907;
	b=bycsarwfKhVzOlt8KWx7eDJFmBRDfLHWPQkdmcqQch6Per157cp5LBdAxvqFZNr16lIX
	 uzQnA+Ce4Hv62uVZZ1Ei611y4TNHxpUVLagh9oDSqr3Rsg1YJv9glEE4jMs2W4HMzTCXR
	 YeNbxIE/95qou7H9fg4loYodfsvREVf+EgpSyHzkMtwXJjm1LEM4VfLGW3wIUFxwFPfTA
	 BHh0a2gYLbsQBEeMr5NIAi1ju/J8HF/4LjjwZaCXhQg8lCox83oGb+A3fEIJUUrC1x+Hu
	 2cXzBXZRorJCtnAdqnwqKIZKRbCmOMyH+kN6S16tXn8I4z0JvRWIPg9pw1/5DHijO+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882907;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=xeT/kKftF2BV517b+3G3t+aCK4MtjhO5Fol7Ecazs/FYJOsoGScsu38DpbcdyQIt+8Yr
	 IX42nhyTmbEHNqRvL+CwKLXfIiPeQZcIeg5XL17NcezrtEK03z/Maf33h0hlzow9abdwn
	 vU6lI9cVa2fzKQjEGbka0B4qU2WYjN0WIvv/i5QkQGRKALW/Ac4LB+6HFEqd7A0jcdIGt
	 xfS4UMrBUNJFqKzFxvRF9nRtaIaocHV3XNRC/p+do+NnLhoDsAqTCb7+I3X8GbFx3KhhS
	 Ugv3xDZ9RSfADC3LhHBUY1O8HMjyRHRvaOVu5xZgx8xMvLz09c/7K/MVtxAhd1KjtKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eugkLg8K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2C3606A33D;
	Mon, 21 Dec 2026 19:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eugkLg8K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FD121F000D9;
	Mon, 21 Dec 2026 19:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882907;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eugkLg8K3d7/f3JIdzM94i6RhAM0tajsgM2aeOkOPchCVGIwwTj9dlcimSRytRYnR
	 /5HlTphbVUGxYmCLaaia4oTo8a/EFmnDIGIRf3OpFfof3ECf9HX08JOI2WXXGW60Aw
	 1f30v+5wIaP/8Jg0sg1yr3L/OGwLmaWUkLy0pQbuf2RCP9oXeUU0TK4lpu55DSGuom
	 ihahPfBiQiJfd3xyD8GYZwoIR4ksCDhkMuzK9MvBCwoUmqo7N/k7OWRgmQg96FEE4V
	 Nqbid4avF7fGVc51/+WvKw1XsyDLUDnFMoNi+6+IDH+B/5TGCi79JsPO9L75uNinuF
	 USuWRrY1gm3BA==
From: netdev-bot+sinfo@kernel.org
To: whipsee@icloud.com
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, matttbe@kernel.org,
 martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
Subject: Re: [PATCH net] mptcp: diag: fix use-after-free in subflow_get_info()
Date: Mon, 21 Dec 2026 19:55:05 +0000
Message-ID: <179788290593.3287.1987456604366975982@kernel.org>
In-Reply-To: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
References: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
