Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798606589;
	b=yxCF9uW23hzmj4m7JbhE0MyipV4GxGDohZfoFsarA6gbf3qony3oIWXUX2hKE5U2yNgO
	 REJtaSW90w9e1Zh4oyYsmdOM8vlw1DcsSS7vpq+jKk3gLNHUSS4eNbfdgmhU5RsYPRUyG
	 iP04/InNBeVtd6Xoom2KhNqhM07ZYi715rA8sR+a20i5zyZZ+bBKhmtXlCAO84s0g23x8
	 0otnvcKMIw96gQlUZ4dKxAw+NfK4A8AGm04zjar0hsOQPsM738kabYbeYPH1WhGi4ZSbo
	 4Uq4jTaKPpugi0xtNmrg2ZDsgi4iE85iX9ic0c+ZpiIEdo0Gkd+Qv1cjG1MA9cLSfgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798606589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XQ6McValyJLMoyi1kP863oZNHq/AS19D6CLZsVslT9c=;
	b=ufKV1RPHqiPZ6/CqH+Fdv7/BUhRGrN7nDZ9hXx1GHTDbI6AVZn4eJmU7bda+8QbownZR
	 O21jKCO/HZEFsqoa1GCOUZarwkp5QWhify2RBjf7QXFYD45xDVtEjMk5tvLyQEKpiLvXR
	 aqSg1VHdDgFG3hAYOFWOnbxWs0hZOezw+8s+VzW5yDds6je7mPXBLVS+f3Oxrmp9wwqNB
	 0suvOyuAuzVsjnjlmFV7a/2cIzq5HfOBObH8LOqaic1ije0sVdiOsDerP/KoAPj2L5lWv
	 5nwcVctQFcfpfR7GuVTAGV9KXLv7/7awVPOTj9CFWXBBIIQ7HrFqEXE8AURgQNmgJ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbS7vhZB;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6A3606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 04:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A6A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mbS7vhZB
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12883212eec.0
        for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 20:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798606588; x=1799211388; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XQ6McValyJLMoyi1kP863oZNHq/AS19D6CLZsVslT9c=;
        b=mbS7vhZBu/XsYL9iVXPC2hQGhOA2u2NSq1hnIqaLpF/xMccE8sHCskTQVYV0drgzPI
         OH2xi6rTVKzmJOgcBYP6uR5QePHsZAW22HgVP9wBxQ2QJcsNpMTo7k065PQkiWaKmgXh
         1YvNi7LdAgN6bMhGftpp9kTIBcFV8BNT4KD0Y89VH08u3N5APOt2w42U8K88YctHYYse
         rwsoGLNbKUvubqDs8reUl5za/u1QD4AZYPvvvo+llyGZX156tolVuo/jnOLilRmI6vPy
         snO0GOMQEjBCOnG+TJooOts01uUzI0yysd+jeK7L5QUnvbHzoRS2s0m8G2sX/gjLmlhT
         nauw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798606588; x=1799211388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XQ6McValyJLMoyi1kP863oZNHq/AS19D6CLZsVslT9c=;
        b=sYOSZ5fOyynKtCHedGvAtTLu6o5SjInkwEBYrMIrZO0rM2XAMVjybh9GCXr5bPHkKo
         pfu/WvTgrsuRcmpoa43xbCceMeOJy74Bk+lw8QvfokBhivNOAzV6A84ng0dNGz49QkWq
         M2tCkLwdQJLcyM03rQYkXfpihMg0/Hvy4mOEqV/OLN/27PLSkTsj1LR6aWYg7txOIUqT
         hf6AKL9Aj8NID8fEhVpayzsiGdXqe0REn8Hni6N/q16mEBUAFpwNh7Ie0MuCHzflvm44
         UXEZWpYNtd/P6pQ7DJ+srrFO1DMnkKPEPSCqfqCL6ddbx7PaXl2TYjwIUDwbR0TUV7+9
         8izQ==
X-Gm-Message-State: AB4q+uE3XUZr7sWcF8SRF+z2Dwu7hg3pTz5slF1jZy6hGSInKJeattst
	lIahhi8KqtNAoZ8oZBa0gPj3mQWn0ahW81sahXlPomwz+QZJ1OfU+5d6KAThixvt1MY=
X-Gm-Gg: AZFdTZfPrQWxwAWII8osdidf/FjG1oMEi3wbJVM4WmB93ao3ue6qH0PsnwcTiC7x941
	Qp1i/Uecj6mdeTQgEq/9wGemoKUiYU/ylUND8GKDJOJHbTQdXRODw/DAwiqW7sec49MCvg/rTaE
	vLi75+W5KoXGUnuWeeqHxdO/pjAdQZZ+ccxbogvPgqDHwsGjXI4hbc3peNKqVl/BTGfVXZj1zSR
	8kN+3WKVcYxhvRJ4nICeXIXQJlDrxeEd8q1LZXWAJo4WDpHW4e0xJ1JU4+VcLf3rDANGo6zplHH
	bCvG8XTgem+vvTCjagZR3qRKfN1wzUEqyxbpIknCh67CX/v+Jv362wnklxfxTc///98Z+Z3zYmg
	A/IsCdKGdbgffWYw2Ijs+aYOAiCvWsYB5jyForoQ4Ot0glMAo4SBxyJzBDVB1HJkegu9anbBrbC
	WpCwkD6jPFvO4ys8TUhHswwVYMvvLOgADtFlyEcYaKpsa7mInr7mEZbanHUop50wKCymgmOqytf
	jcShHOIw5EzzSMoSUUMtuJrwA+KCBBaORXC7Rml+9Pp59z/QYPPIemw+R6eNtv3YT/Rxnj5bvZF
	QtHUg2C4CIrflRptmyxu6qa8h4zNjhI9JCmBLwP/diwRVHFWuG5/4S+7QTPJvMf3pg==
X-Received: by 2002:a05:7300:2149:b0:386:b070:6f1c with SMTP id 5a478bee46e88-38b278e4026mr40805625eec.21.1798606588473;
        Tue, 29 Dec 2026 20:56:28 -0800 (PST)
Received: from localhost ([69.63.205.27])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm122818632eec.24.2026.12.29.20.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:56:28 -0800 (PST)
From: Lin Lei <llleigoing@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: MPTCP Linux <mptcp@lists.linux.dev>
Subject: Re: [PATCH mptcp-net] mptcp: avoid underflow when growing subflow rcvbuf
Date: Wed, 30 Dec 2026 04:56:25 +0000
Message-ID: <20261230045625.453715-1-llleigoing@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <0f883d8b-f041-43d9-9905-ecfea7e229ca@kernel.org>
References: <20261129085228.2007714-1-llleigoing@gmail.com> <3d0b3220-0627-4656-9b33-21e9be2c89e8@kernel.org> <0f883d8b-f041-43d9-9905-ecfea7e229ca@kernel.org>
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

Hi Matt,

On 29/12/2026 20:07, Matthieu Baerts wrote:
> On 29/12/2026 19:58, Matthieu Baerts wrote:
>>> Fixes: aa251c84636c ("tcp: fix too slow tcp_rcvbuf_grow() action")
> 
> I forgot to add: Please keep this tag, but can you target "mptcp-next"
> for the v2? This only affects the performance, in uncommon setups: if we
> follow the netdev rules, this is not urgent, no need to have it in -net now.

I agree with your approach: since @copied is measured at the MPTCP
level, comparing it against the previous MPTCP estimate keeps the
slow-start delta consistent rather than only masking the underflow.
I tested all three scenarios in KVM and they all work well with v2.

I have sent v2 targeting mptcp-next with the Fixes tag preserved:
https://lore.kernel.org/r/20261230044731.453042-1-llleigoing@gmail.com

Best regards,
Lin Lei
