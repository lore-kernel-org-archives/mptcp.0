Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435271;
	b=d4crNs/wCv04LkDyH1n0quvWHma1fdA5EqFxqA279vLaWm5bYNo/WgTXLirBC51YXrEz
	 R/WS/LNaFILsBMgnSkNr7tC7FPLumgKFd5FijU7mTkkltYTyMTZ2MH2F/NvLBUeRLO2VM
	 4aiU2SzN5qS47dBgZ/pWhMvBe9QP4N81ioNviPVXa6Nfa72xmv7NDn4JOkOHPBiuQfd71
	 /0AhxmINAdgzXLAKUXZUC+RyiggjtxMsL0Mz4vU16dG/pleUeqp81jTJzxgetx4xvs2/O
	 Ddi6ljxNtgZcVg/oiHjRl3t3MVhhgIzv1wc8NiJR50tvd2mYT7R1sLRx/khZ9cv2UZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435271;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=rKfU8XQNfE8TZX99x/CbLhrgYeUECO9zZo+rAtrscLQ=;
	b=2d5yKcdPuJ8qtzWcJMnPaWBKKY7DF/4+FiopEM8gXZFf67aNYy5TNmpnvEzEMCail3v8
	 xAIvIBSevuAFEVEh3R4+BoHRicQy4MRFkMWUBRebXTCm30/tJkg3hk66879JANXUZgDKO
	 MweX/VlUq8T7+GsJjV4388zo89speQj6kMh7+YITKqcEpB5yroN4eMr+vMdFmw7mH5Gvh
	 LThfhmjGoOfZMU1Ib5nE5eKF68Avy8hMf6CV7t5PKB404TbKHzLtb3ZFjG3YK4y240mH5
	 BKInLQ3Y8kZXJqGyfH0ZCjQiGhaV8jeWhjhqrVrY1W/WUfOT1juu9C8TRpRw60qSamw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=iveOB2zQ;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=gqHqJUZ5;
	arc=none smtp.remote-ip=125.209.209.74
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9117606A322
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 01:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9117606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=iveOB2zQ;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=gqHqJUZ5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435263;
	bh=rKfU8XQNfE8TZX99x/CbLhrgYeUECO9zZo+rAtrscLQ=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=iveOB2zQFr3nnCx8al9V8zQ4VzpTIFT8j6xziH5Yp0YjAgF6S4WWtptu0XnOuIeRv
	 FjNarPh3pu54FjcXNXdxK+4gO/5BWZPELRO1e44eGnEYtyJg3E2w+3JQxsUEg0Fomb
	 zvfN4kk3tLhnAzpzZRQtxAiw7/ZecXSKJXtCRCuUQOPU7CHf0ri3J39ghvaTyfl459
	 hN7RGoiE8qL6pmAlH8trG1lxuhieT323FEJrmiu8Q9weiJipSPecbkdBg/Omd/5OZb
	 byTju/IqUms6xe7OgsCiyQPNNE/CrVJ2zseIQxkpUahwK038NMpOUxslsCdLvhee2M
	 vGeNVzEV6CLCA==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id T7QK4C9gRiej4BsigwnH2w
  for <mptcp@lists.linux.dev>;
  Sat, 05 Dec 2026 01:47:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435262; bh=rKfU8XQNfE8TZX99x/CbLhrgYeUECO9zZo+rAtrscLQ=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=gqHqJUZ5B3pP79cfqvKqg563ZzHvDx8AIBWx4PXdrNYff9WLLyr5FX/PHV+zcXMfx
	 VVBEheQfQf+zm+ORX1bp1zc+gUBW2XturvIgv2PM2ld1PbsgsmIfZQQaOAxLE49M35
	 UvzYsB2ZfdGprXFf64BV12wlvtXUKpmB3NTj7bvHafmFIe1w9L7+O1YalJQqVF+9OE
	 lU2H09isBEJ/EUCmMt13UfyNT4zkdoVWkq309BQa5ziZPJ099fUrh3C6I58sbhUGFH
	 g+lr/JXjz5vdF60uP1d5LVjH+5I0ExLnFoDgl64az9m7HOHxRJjzK5yArVV26EvOsG
	 JEBNjfyBNRDww==
X-Session-ID: CYt3VxaDQJa59FyPr0Hrlg
X-Works-Send-Opt: wdbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAuqjAuraAvqKAU/FokYjHmm
Date: Sat, 05 Dec 2026 10:47:42 +0900
X-Works-Smtp-Source: sqnmFAMlFqJZ+HmZFo2Z+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id CYt3VxaDQJa59FyPr0Hrlg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:47:42 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
 David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Kalpan Jani <kalpan.jani@mpiricsoftware.com>,
 MPTCP CI <wpasupplicant.patchew@gmail.com>, netdev@vger.kernel.org,
 mptcp@lists.linux.dev
Subject: Re: [PATCH net] mptcp: pm: preserve the port when removing ID 0
In-Reply-To: <d021e6e0-1c96-40f0-8aca-e6096761eb85@kernel.org>
References: <179633974213.577499.3953204420789445318@skku.edu>
 <d021e6e0-1c96-40f0-8aca-e6096761eb85@kernel.org>
Message-ID: <179643157808.1720724.7878838225779958071@skku.edu>
Content-Type: text/plain; charset="us-ascii"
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

On Fri, Dec 04, 2026 at 12:05:09PM +0100, Matthieu Baerts wrote:
> I think the root cause of your issue is there: an ID 0 ADD_ADDR
> shouldn't be announced with a port
>
> Could that help for your case?

Yes. Your changes address the root cause by keeping a nonzero-port endpoint
from being reclassified as ID 0 and by normalizing the MPC endpoint lookups.
My patch instead makes removal tolerate a port-specific ID 0 entry that
should not have been created.

I will rework v2 around your approach and run the full MPTCP selftest and
packetdrill suites in addition to the reproducer.

pw-bot: cr
