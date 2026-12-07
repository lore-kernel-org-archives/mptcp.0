Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677216;
	b=vWDjPBbgiXd+vG/oDoSlKYyY6EIOabXvfYAkZgiEEUC2nWf01gqvv5ymzSWGMgAYSio3
	 gv61MsBNjUH8LLIBxMNwKf6spaiwTqMWzwnB19+XHanpUVe1KniX6OM3DAin1XPA0yrWI
	 yDXfA4izMfEgEocOM/Y8saBkSCgAiXRJrkAOpOvxJRBnPRLlbUrJQFzHCWPqTKtzvIn7K
	 nZPbNxZyRGae5txKhheSz1JypgzdgZbt5kFc5tRhRV72ySmTxrVMOb4DkJfk1yhvOIq5B
	 x3qzXQVKqSD6nHNDtMX+ZbZtiuAS01oqc+IxF4WIiYhvS4bO1Ltbep0LajUUoWTObSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677216;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=22X2d/8uI2uAYtRZIPgK+WQAZTR0FBvZSd7o4Q62i0k=;
	b=0tnnQkrsgkQyilxjTvkR1RBQrxGX9T5w5UP5MLKnTrgRLWa6UDLlWuVnOixhKYz9XKOn
	 pFqcHZ/EoX89MUoNAhOOiewLaZlG94bdfs3EAauq3pAW/UwqNqQPfzX2h5ghiObDvPYzZ
	 tMGS2RnpBfmsph8g97ND+B9hjAtp9c3xouoF5AXUtz07XaeswwvDG1I3RXEMGuel/wDPB
	 bDIRoQd/Iuyfo6nyfnup7zXv7BUv1KccSLY8CEQLqWELOcv3gnvsesHtHd1w3f2ggfqdU
	 y0eAtbCHMR9njM/RlvxuwfcmcFaogrs83wDp0YVxJFoeSQyhaIzKmy87OBKtuWoO/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="eaGFjQt/";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=T02ZZviv;
	arc=none smtp.remote-ip=125.209.209.22
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D642606A692
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 21:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D642606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=eaGFjQt/;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=T02ZZviv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796677208;
	bh=QujHAzn7cBKuSG8zgDrvn0zmn3JojL33YpvKEDjR4wA=;
	h=From:Date:Subject:Message-ID:To:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=eaGFjQt/BwZc21iMlleMH2GLL81OL++9iyH7dApVhT54z/vEl1l1qKZC2r0FlqpFO
	 dsDbeYl7Pfq+4ldEjea/Yj3zMwV52UYHn9unjXp/3Iei6ThCvaXSKncdn4LSjJux/5
	 4669RwIyaPfG080HBNLBrdz2jq/SjhaIiL7ZMHI+cP5i5cUKv+kwks81WC/v7AqLEG
	 Hiv9ZNaRNXFDOdBXImrKbMjZ7W9cGs0UVFLPwEbgMcvNmdV8SLO6MZnEOFaKyAsKPY
	 gI/TQA1rqe8WC4w2cAJgUwQg83eBr2CY78DLPKOjKgwRckAZWjfDgpG6uvDy5gWw+4
	 WnA5ryc0n4I8A==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id PMNYBuYHTqaAJxq3JJnjyw
  for <mptcp@lists.linux.dev>;
  Mon, 07 Dec 2026 21:00:08 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796677208; bh=QujHAzn7cBKuSG8zgDrvn0zmn3JojL33YpvKEDjR4wA=;
	h=From:Date:Subject:Message-ID:To:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=T02ZZvivAc0QV0w8r2sNCDT1zvNyTjaFfZfUfRcg0YH68V1ZZNnBsTAFkVrb8nh2V
	 +/N5T8AGSfU1XP2KTsDwpLRFohLY5LqncWK9mdrxpmY+Pzjqe3UQEaMJ0cu0PIbJCU
	 N8RRQ8iZcJZcMXa63AgD8lrH6wTvsUVPjJQlr/sJrL3FgG15bB2S9btGIRYVmP4luc
	 DfYMpl3IfZo+lsVW3gsIqTMcLlfugW7tiO24NpCZ851DG/lNQOTumhoXmCrJHd1ntd
	 Qj+t0gov3a5UiUiM6Sd7Z7nweRK8Pp2GTwbEWbBs1gosFB8OeKarCcPT1gAgiqil4T
	 d+RJkpwInL52Q==
X-Session-ID: DF9oVyBhSWuyRiOQZx-3iA
X-Works-Send-Opt: wdbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAuqjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: IqYdFoMlFqJZ+HmXKA2d+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id DF9oVyBhSWuyRiOQZx-3iA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Mon, 07 Dec 2026 21:00:07 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
Date: Tue, 08 Dec 2026 05:55:52 +0900
Subject: Re: [PATCH net] mptcp: pm: reset MPC endpoint ID after flush
Message-ID: <179667695213.1221703.7693795763640185354@skku.edu>
In-Reply-To: <179667677763.3307.15280781782176431140@kernel.org>
References: <179667007695.285824.12551496470670154530@skku.edu>
 <179667677763.3307.15280781782176431140@kernel.org>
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
To: netdev-bot+sinfo@kernel.org
Cc: Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>,
 Geliang Tang <geliang@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Kalpan Jani <kalpan.jani@mpiricsoftware.com>,
 netdev@vger.kernel.org, mptcp@lists.linux.dev

> - Whether the issue was actually triggered, or is only theoretical
>   (e.g. found by LLM and not proven at runtime). If it was triggered
>   please include the symptoms, like the stack trace or kernel messages.

It was triggered at runtime, in a mptcp_join.sh-style test on net with
the port-endpoint fix [1] applied: on the server, add a signal endpoint
with ID 2 on the address of the initial subflow, establish a connection,
flush the endpoints, add a port-bearing signal endpoint that reuses ID 2,
then delete it.

There is no stack trace or kernel message; the symptom is the wrong
RM_ADDR ID. A kprobe on mptcp_pm_remove_addr() shows that after the
flush msk->mpc_endpoint_id is still 2, so deleting the new endpoint
queues RM_ADDR for ID 0 instead of ID 2. With this patch the flush
resets it to 0 and the RM_ADDR carries ID 2. mptcp_join.sh passes with
the patch.

[1] https://lore.kernel.org/all/179654229702.483753.14916978481562491065@skku.edu/
